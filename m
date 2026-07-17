From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: migrate from electron_40 to electron_42
Date: Fri, 17 Jul 2026 10:25:48 +0000
Message-ID: <542528.rc3602376356@nixpkgs.nixlore.dev>
In-Reply-To: <542528.patch.ee8b23cf07c1@nixpkgs.nixlore.dev>
References: <542528@nixpkgs.nixlore.dev> <542528.patch.ee8b23cf07c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542528#discussion_r3602376356
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -8,7 +8,7 @@
>    makeDesktopItem,
>    copyDesktopItems,
>    vencord,
> -  electron_40,
> +  electron_42,

just out of interest: is there a reason why electron is always pinned? one could just use `electron` here to get the latest version at all times
