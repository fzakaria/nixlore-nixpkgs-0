From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: 2.6.0.0 -> 2.7.0.0
Date: Sun, 04 Jan 2026 16:28:49 +0000
Message-ID: <476404.rc2659777760@nixpkgs.nixlore.dev>
In-Reply-To: <476404.patch.14fcc7b57d9c@nixpkgs.nixlore.dev>
References: <476404@nixpkgs.nixlore.dev> <476404.patch.14fcc7b57d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476404#discussion_r2659777760
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
> @@ -1,25 +1,34 @@
> [...]
>    buildDotnetModule,
>    fetchFromGitHub,
> +  fetchpatch2,
> +  dotnetCorePackages,
> +  bc,
>    copyDesktopItems,
>    icoutils,
>    makeDesktopItem,

```suggestion
  makeDesktopItem,
  versionCheckHook,
```
