From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: rename conflicting src attribute
Date: Fri, 05 Jun 2026 13:39:26 +0000
Message-ID: <528116.rc3363011254@nixpkgs.nixlore.dev>
In-Reply-To: <528116.patch.d4fb7e627b18@nixpkgs.nixlore.dev>
References: <528116@nixpkgs.nixlore.dev> <528116.patch.d4fb7e627b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528116#discussion_r3363011254
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -10,7 +10,7 @@
>    makeWrapper,
>    makeDesktopItem,
>    requireFile,
> -  src ? null,
> +  overrideSrc ? null,

Override is a verb so this sounds like a boolean, maybe `overriddenSrc` or `customSrc` would be clearer
