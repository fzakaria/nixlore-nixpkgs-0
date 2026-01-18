From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] man-db: adopt, use new GitLab repo, cleanup
Date: Sun, 18 Jan 2026 20:52:00 +0000
Message-ID: <479130.rc2702716594@nixpkgs.nixlore.dev>
In-Reply-To: <479130.patch.fd202dc55bea@nixpkgs.nixlore.dev>
References: <479130@nixpkgs.nixlore.dev> <479130.patch.fd202dc55bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479130#discussion_r2702716594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
> @@ -20,13 +27,16 @@ let
> [...]
>    pname = "man-db";
>    version = "2.13.1";
>  
> -  src = fetchurl {
> -    url = "mirror://savannah/man-db/man-db-${version}.tar.xz";
> -    hash = "sha256-iv67b362u4VCkpRYhB9cfm8kDjDIY1jB+8776gdsh9k=";
> +  src = fetchFromGitLab {
> +    inherit (finalAttrs) pname version;

```suggestion
```
