From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igs-client: init at 0-unstable-2025-07-14
Date: Thu, 07 Aug 2025 04:44:49 +0000
Message-ID: <431563.rc2259029459@nixpkgs.nixlore.dev>
In-Reply-To: <431563.rc2258602143@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev> <431563.rc2258602143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563#discussion_r2259029459
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igs-client/package.nix b/pkgs/by-name/ig/igs-client/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  versionCheckHook,
> +  nix-update-script,
> +  makeWrapper,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "igs-client";
> +  version = "20250806-git";

So are a lot of things (including the way I did the version). It's hard to keep on top of it all. Thanks for pointing to the docs.
