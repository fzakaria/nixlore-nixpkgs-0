From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 01:10:53 +0000
Message-ID: <481112.rc2701905697@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2701903091@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2701903091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2701905697
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -30,7 +32,8 @@
>    zfsSupport ? false,
>    xenSupport ? false,
>    xenPvhSupport ? false,
> -  kbdcompSupport ? false,
> +  corebootSupport ? false,

right i forgot about that
