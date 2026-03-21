From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moz-idb-edit: init at unstable-2025-10-13
Date: Sat, 21 Mar 2026 06:46:08 +0000
Message-ID: <501762.rc2969232825@nixpkgs.nixlore.dev>
In-Reply-To: <501762.patch.7649f068809e@nixpkgs.nixlore.dev>
References: <501762@nixpkgs.nixlore.dev> <501762.patch.7649f068809e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501762#discussion_r2969232825
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moz-idb-edit/package.nix b/pkgs/by-name/mo/moz-idb-edit/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  python3,
> +  fetchgit,
> +}:
> +
> +with python3.pkgs;


`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]

[^1]: `with` before small scopes, like lists, is fine
```suggestion
```
