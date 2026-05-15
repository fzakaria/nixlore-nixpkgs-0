From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbkdf2-password-hash: init at 0-unstable-2024-03-21
Date: Fri, 15 May 2026 18:32:37 +0000
Message-ID: <519567.rc3250203680@nixpkgs.nixlore.dev>
In-Reply-To: <519567.patch.ee20de5347aa@nixpkgs.nixlore.dev>
References: <519567@nixpkgs.nixlore.dev> <519567.patch.ee20de5347aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519567#discussion_r3250203680
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbkdf2-password-hash/package.nix b/pkgs/by-name/pb/pbkdf2-password-hash/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  fetchgit,
> +  lib,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "pbkdf2-password-hash";
> +  version = "0.1.0";

If this has no tags you wan to use this version format:
`0-unstable-YYYY-MM-DD` (Date of commit)

https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
