From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: 1.3.5 -> 1.5.0
Date: Sun, 31 May 2026 19:57:51 +0000
Message-ID: <516996.rc3330848744@nixpkgs.nixlore.dev>
In-Reply-To: <516996.patch.4ee4fa98d522@nixpkgs.nixlore.dev>
References: <516996@nixpkgs.nixlore.dev> <516996.patch.4ee4fa98d522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516996#discussion_r3330848744
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bacnet-stack/package.nix b/pkgs/by-name/ba/bacnet-stack/package.nix
> @@ -2,34 +2,42 @@
> [...]
>    '';
>  
>    meta = {
>      description = "BACnet open source protocol stack for embedded systems, Linux, and Windows";
> -    platforms = lib.platforms.linux;
> +    homepage = "https://bacnet.sourceforge.net/";
> +    changelog = "https://github.com/bacnet-stack/bacnet-stack/releases/tag/bacnet-stack-${finalAttrs.version}";
>      license = lib.licenses.gpl2Plus;

License seems to have changed upstream https://github.com/bacnet-stack/bacnet-stack/tree/bacnet-stack-1.5.0/license, might need some adjustment.
