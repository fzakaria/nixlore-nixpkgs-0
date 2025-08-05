From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] internalallthethings: init at 0-unstable-2025-08-03
Date: Tue, 05 Aug 2025 05:40:45 +0000
Message-ID: <431024.rc2253162911@nixpkgs.nixlore.dev>
In-Reply-To: <431024.patch.156b475138d7@nixpkgs.nixlore.dev>
References: <431024@nixpkgs.nixlore.dev> <431024.patch.156b475138d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431024#discussion_r2253162911
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/internalallthethings/package.nix b/pkgs/by-name/in/internalallthethings/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  stdenvNoCC,
> +  python3Packages,
> +  ...

```suggestion
```
ellipses don't belong in package recipes, callPackage is able to provide the necessary args
