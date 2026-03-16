From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inventree: 1.1.10 -> 1.2.3 and many fixes
Date: Mon, 16 Mar 2026 10:51:38 +0000
Message-ID: <499577.rc2939593246@nixpkgs.nixlore.dev>
In-Reply-To: <499577.patch.9913773c0d81@nixpkgs.nixlore.dev>
References: <499577@nixpkgs.nixlore.dev> <499577.patch.9913773c0d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499577#discussion_r2939593246
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -68,7 +69,7 @@ python3.pkgs.buildPythonApplication rec {
>    dependencies =
>      with python3.pkgs;
>      [
> -      django
> +      django_5

```suggestion
      django
```
