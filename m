From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable EROFS per-CPU workers and page cache share
Date: Thu, 26 Nov 2026 04:19:59 +0000
Message-ID: <591151.rc4703847252@nixpkgs.nixlore.dev>
In-Reply-To: <591151.patch.68cfd34d87d4@nixpkgs.nixlore.dev>
References: <591151@nixpkgs.nixlore.dev> <591151.patch.68cfd34d87d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591151#discussion_r4703847252
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -769,6 +769,8 @@ let
>  
>        EROFS_FS_ZIP_DEFLATE = whenAtLeast "6.6" yes;
>        EROFS_FS_ZIP_ZSTD = whenAtLeast "6.10" yes;
> +      EROFS_FS_PCPU_KTHREAD = whenAtLeast "6.3" yes;
> +      EROFS_FS_PAGE_CACHE_SHARE = whenAtLeast "7.0" yes;

Looks like EROFS_FS_PAGE_CACHE_SHARE is marked as experimental?
