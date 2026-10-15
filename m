From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Thu, 15 Oct 2026 14:31:51 +0000
Message-ID: <445238.rc4284299111@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc4279958736@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc4279958736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r4284299111
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  buildGoModule,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "0.19.2";
> +  src = fetchFromGitHub {
> +    owner = "Flomp";

Oops! Yes, thanks, done.
