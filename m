From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Thu, 11 Dec 2025 11:58:31 +0000
Message-ID: <433676.rc2610311598@nixpkgs.nixlore.dev>
In-Reply-To: <433676.rc2511551179@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.rc2511551179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2610311598
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -66,6 +70,61 @@ in
> [...]
> +        combined;
> +
> +      preConfigure = ''
> +        export NGX_RUSTC_OPT="--config ${src}/.cargo/config.toml"
> +        export OPENSSL_NO_VENDOR=1
> +      '';
> +
> +      inputs = [

Sorry, I was mistaken.
