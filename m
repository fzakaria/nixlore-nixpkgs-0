From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trelby: Update homepage
Date: Tue, 16 Sep 2025 05:40:28 +0000
Message-ID: <443308.rc2350894678@nixpkgs.nixlore.dev>
In-Reply-To: <443308.patch.6c28813c41ae@nixpkgs.nixlore.dev>
References: <443308@nixpkgs.nixlore.dev> <443308.patch.6c28813c41ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443308#discussion_r2350894678
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trelby/package.nix b/pkgs/by-name/tr/trelby/package.nix
> @@ -51,7 +51,7 @@ python3Packages.buildPythonApplication rec {
>  
>    meta = {
>      description = "Free, multiplatform, feature-rich screenwriting program";
> -    homepage = "www.trelby.org";
> +    homepage = "htttps://www.trelby.org";

```suggestion
    homepage = "https://www.trelby.org";
```
one too many T
