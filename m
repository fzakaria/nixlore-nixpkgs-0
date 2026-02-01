From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcv: init at v0.3.1
Date: Sun, 01 Feb 2026 22:35:18 +0000
Message-ID: <483145.rc2752057663@nixpkgs.nixlore.dev>
In-Reply-To: <483145.rc2751856440@nixpkgs.nixlore.dev>
References: <483145@nixpkgs.nixlore.dev> <483145.rc2751856440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483145#discussion_r2752057663
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "dcv";
> +  version = "v0.3.1";

Well there is some rules written within `pkgs/README.md`, also in `doc/language-frameworks`. The rest is a bit scattered around, generally within tracking issues (that start an effort to migrate away some patterns).
There is also a long discussion about theses unwritten style guide:
- https://github.com/NixOS/nixpkgs/issues/387072
