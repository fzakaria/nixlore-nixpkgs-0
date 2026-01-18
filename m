From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpPackages.phan: migrate to buildComposerProject2 and add versionCheckHook; 5.5.1 -> 6.0.0
Date: Sun, 18 Jan 2026 17:55:03 +0000
Message-ID: <440374.rc2702603700@nixpkgs.nixlore.dev>
In-Reply-To: <440374.patch.81c11051dcf1@nixpkgs.nixlore.dev>
References: <440374@nixpkgs.nixlore.dev> <440374.patch.81c11051dcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440374#discussion_r2702603700
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phan/default.nix b/pkgs/development/php-packages/phan/default.nix
> @@ -2,21 +2,27 @@
> [...]
>      pname = "phan";
> -    version = "5.5.1";
> +    version = "6.0.0";
>  
>      src = fetchFromGitHub {
>        owner = "phan";
>        repo = "phan";
>        rev = finalAttrs.version;

Nit:

```suggestion
      tag = finalAttrs.version;
```
