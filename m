From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.6.0_=E2=86=92_1.7.0?=
Date: Mon, 15 Jun 2026 15:27:09 +0000
Message-ID: <531970.rc3414641641@nixpkgs.nixlore.dev>
In-Reply-To: <531970.patch.b1c5eac91be8@nixpkgs.nixlore.dev>
References: <531970@nixpkgs.nixlore.dev> <531970.patch.b1c5eac91be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531970#discussion_r3414641641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -6,21 +6,25 @@
> [...]
>    nix-prefetch-fossil,
>    nix-prefetch-git,
>    nix-prefetch-pijul,
> -  removeReferencesTo,
> +  installShellFiles,
> +  withBashCompletion ? true,
> +  withZshCompletion ? true,
> +  withFishCompletion ? true,

```suggestion
```
There is not much point in having such options
