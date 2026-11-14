From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: Add option to setup extra domains
Date: Sat, 14 Nov 2026 01:22:17 +0000
Message-ID: <557182.rc4570528286@nixpkgs.nixlore.dev>
In-Reply-To: <557182.patch.e6036eb1a08c@nixpkgs.nixlore.dev>
References: <557182@nixpkgs.nixlore.dev> <557182.patch.e6036eb1a08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557182#discussion_r4570528286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -12,6 +12,11 @@ let
>    defaultUser = "paperless";
>    defaultFont = "${pkgs.liberation_ttf}/share/fonts/truetype/LiberationSerif-Regular.ttf";
>  
> +  nginxAliases =

```suggestion
  # in case any aliases are configured forward them to the django settings so that they work as expected
  nginxAliases =
```
