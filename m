From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frodo4: init at 4.5
Date: Sat, 31 Jan 2026 10:32:23 +0000
Message-ID: <480501.rc2749363933@nixpkgs.nixlore.dev>
In-Reply-To: <480501.patch.b245e75e06e7@nixpkgs.nixlore.dev>
References: <480501@nixpkgs.nixlore.dev> <480501.patch.b245e75e06e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480501#discussion_r2749363933
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frodo4/package.nix b/pkgs/by-name/fr/frodo4/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  buildInputs = [
> +    SDL2
> +  ];
> +
> +  configureScript = "./autogen.sh";
> +
> +  meta = {

It is required to set meta.platforms` unless other builders set it already.
