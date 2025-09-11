From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.options.optionAttrSetToDocList: add `visible = "transparent"`
Date: Thu, 11 Sep 2025 12:49:04 +0000
Message-ID: <441782.rc2340693350@nixpkgs.nixlore.dev>
In-Reply-To: <441782.patch.6c2044247912@nixpkgs.nixlore.dev>
References: <441782@nixpkgs.nixlore.dev> <441782.patch.6c2044247912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441782#discussion_r2340693350
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -113,7 +113,11 @@ rec {
>        : Optional boolean indicating whether the option is for NixOS developers only.
>  
>        `visible`
> -      : Optional boolean indicating whether the option shows up in the manual. Default: true. Use false to hide the option and any sub-options from submodules. Use "shallow" to hide only sub-options.
> +      : Optional boolean indicating whether the option shows up in the manual.

```suggestion
      : Optional, whether the option and/or sub-options show up in the manual.
```
