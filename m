From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Mon, 10 Nov 2025 17:52:44 +0000
Message-ID: <433676.rc2511456504@nixpkgs.nixlore.dev>
In-Reply-To: <433676.r3444465058@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.r3444465058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2511456504
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -66,6 +70,61 @@ in
> [...]
> +      '';
> +
> +      inputs = [
> +        openssl
> +        cargo
> +        rustPlatform.bindgenHook
> +        #rustPlatform.cargoSetupHook
> +        #rustPlatform.maturinBuildHook

I'd propose to remove these two commented lines, as these are obviously not needed.
