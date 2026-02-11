From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.15.10 -> 0.18.8
Date: Wed, 11 Feb 2026 05:53:55 +0000
Message-ID: <473706.rc2791531644@nixpkgs.nixlore.dev>
In-Reply-To: <473706.patch.723510689ed7@nixpkgs.nixlore.dev>
References: <473706@nixpkgs.nixlore.dev> <473706.patch.723510689ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473706#discussion_r2791531644
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -25,51 +25,47 @@
>    turbo,
>    webkitgtk_4_1,
>    wrapGAppsHook4,
> -  yq,
> +  dart-sass,
> +  fetchpatch,

```suggestion
```
It doesn't seem to be used
