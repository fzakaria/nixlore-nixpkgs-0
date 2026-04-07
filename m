From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsie: 5.0.0 -> 6.2.0
Date: Tue, 07 Apr 2026 19:22:34 +0000
Message-ID: <507361.rc3047359504@nixpkgs.nixlore.dev>
In-Reply-To: <507361.patch.9e64032f7cfe@nixpkgs.nixlore.dev>
References: <507361@nixpkgs.nixlore.dev> <507361.patch.9e64032f7cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507361#discussion_r3047359504
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -10,13 +10,14 @@
> [...]
> +  version = "5.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "keshavbhatt";
>      repo = "whatsie";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-GVXwZZFfPqAmBrP95zleHc2PpMMBj/8xZdW4JpFdYVs=";
> +    fetchSubmodules = true;

```
find_package(notify-qt${QT_VERSION_MAJOR} QUIET CONFIG)
if (notify-qt${QT_VERSION_MAJOR}_FOUND)
    add_library(notify-qt ALIAS notify-qt${QT_VERSION_MAJOR})
```
Let's package libnotify-qt separately.
