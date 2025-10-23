From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 9.18.0 -> 9.20.0
Date: Thu, 23 Oct 2025 18:39:30 +0000
Message-ID: <445972.rc2456692211@nixpkgs.nixlore.dev>
In-Reply-To: <445972.patch.4b30ce9cf6ff@nixpkgs.nixlore.dev>
References: <445972@nixpkgs.nixlore.dev> <445972.patch.4b30ce9cf6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445972#discussion_r2456692211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todoist-electron/package.nix b/pkgs/by-name/to/todoist-electron/package.nix
> @@ -54,6 +56,9 @@ appimageTools.wrapAppImage {
>        kylesferrazza
>        pokon548
>      ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

```suggestion
    platforms = lib.attrNames sources;
```
