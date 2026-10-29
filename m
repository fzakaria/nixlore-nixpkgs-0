From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvx: init at 0-unstable-2026-10-04
Date: Thu, 29 Oct 2026 21:50:39 +0000
Message-ID: <570409.rc4418278920@nixpkgs.nixlore.dev>
In-Reply-To: <570409.rc4416408752@nixpkgs.nixlore.dev>
References: <570409@nixpkgs.nixlore.dev> <570409.rc4416408752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570409#discussion_r4418278920
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvx/package.nix b/pkgs/by-name/nv/nvx/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nvx";
> +  version = "0-unstable-2026-10-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "nvx";
> +    rev = "v0.1.0-dev.9653b1e1419b";

Thanks for the review. Fixed now.
