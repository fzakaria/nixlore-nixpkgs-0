From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlist: 4.1.10 -> 4.2.1
Date: Sun, 26 Apr 2026 02:52:27 +0000
Message-ID: <509040.rc3142896632@nixpkgs.nixlore.dev>
In-Reply-To: <509040.rc3142868527@nixpkgs.nixlore.dev>
References: <509040@nixpkgs.nixlore.dev> <509040.rc3142868527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509040#discussion_r3142896632
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlist/frontend.nix b/pkgs/by-name/op/openlist/frontend.nix
> @@ -1,52 +1,52 @@
> [...]
> +    cp -r ${finalAttrs.i18n}/* src/lang/
> +  '';
> +
>    nativeBuildInputs = [
>      nodejs
> -    pnpmConfigHook
> -    pnpm_9
> +    pnpm

I want to upgrade to use v10, but I forgot that pnpm should be pinned...
 Resolved now.
