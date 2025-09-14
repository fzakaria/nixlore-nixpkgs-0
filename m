From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lixPackageSets.lix=5F2=5F93.lix:_restore_lowdow?= =?utf-8?q?n_=E2=89=A5_1.4_patch?=
Date: Sun, 14 Sep 2025 08:59:46 +0000
Message-ID: <442624.rc2347203605@nixpkgs.nixlore.dev>
In-Reply-To: <442624.rc2347067232@nixpkgs.nixlore.dev>
References: <442624@nixpkgs.nixlore.dev> <442624.rc2347067232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442624#discussion_r2347203605
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -159,6 +159,15 @@ lib.makeExtensible (
>            inherit src;
>            hash = "sha256-YMyNOXdlx0I30SkcmdW/6DU0BYc3ZOa2FMJSKMkr7I8=";
>          };
> +
> +        patches = [
> +          # Support for lowdown >= 1.4, https://gerrit.lix.systems/c/lix/+/3731
> +          (fetchpatch2 {

> Was it a conscious decision to use fetchpatch2 here?

No idea, this change was authored by @sternenseemann
