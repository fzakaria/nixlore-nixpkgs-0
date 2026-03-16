From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inventree: 1.1.10 -> 1.2.3 and many fixes
Date: Mon, 16 Mar 2026 10:51:44 +0000
Message-ID: <499577.rc2939593742@nixpkgs.nixlore.dev>
In-Reply-To: <499577.patch.9913773c0d81@nixpkgs.nixlore.dev>
References: <499577@nixpkgs.nixlore.dev> <499577.patch.9913773c0d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499577#discussion_r2939593742
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -3,26 +3,27 @@
> [...]
> -  python3 = python312.override {
> +  python3 = python313.override {
>      self = python3;
> -    packageOverrides = self: super: {
> -      django = super.django_4;
> +    packageOverrides = _: super: {
> +      django = super.django_5;
> +      django_4 = super.django_5; # For django-stdimage

```suggestion
```
