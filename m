From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: 3.12.0 -> 3.16.0
Date: Mon, 13 Apr 2026 21:05:43 +0000
Message-ID: <509274.rc3075818535@nixpkgs.nixlore.dev>
In-Reply-To: <509274.patch.5ca7f3d9ee0f@nixpkgs.nixlore.dev>
References: <509274@nixpkgs.nixlore.dev> <509274.patch.5ca7f3d9ee0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509274#discussion_r3075818535
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation {
>  
>    yarnOfflineCache = fetchYarnDeps {
>      yarnLock = "${src}/frontend/yarn.lock";
> -    hash = "sha256-aYgTdHrorLNBYVNwVyYSTfAqtvn1JB0FBAkoem0vNSU=";
> +    hash = "sha256-zODHmPziWObiWQMXlBs2e3sSDsClOHy2xVqq7XVf39U=";

```suggestion
    hash = "sha256-Zg51XvfkwMoaxVQJf4jOquyY5kUqCHtu9/XF5EXDm/c=";
```
