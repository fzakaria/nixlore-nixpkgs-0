From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igs-client: init at 0-unstable-2025-07-14
Date: Thu, 07 Aug 2025 04:41:12 +0000
Message-ID: <431563.rc2259023168@nixpkgs.nixlore.dev>
In-Reply-To: <431563.rc2258602143@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev> <431563.rc2258602143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563#discussion_r2259023168
X-GitHub-Login: acid-bong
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

It's all over Nixpkgs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
