From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlist: 4.1.10 -> 4.2.1
Date: Sun, 26 Apr 2026 02:18:28 +0000
Message-ID: <509040.rc3142868527@nixpkgs.nixlore.dev>
In-Reply-To: <509040.patch.dd64cb0a6d34@nixpkgs.nixlore.dev>
References: <509040@nixpkgs.nixlore.dev> <509040.patch.dd64cb0a6d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509040#discussion_r3142868527
X-GitHub-Login: Prince213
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

Why is pnpm unpinned?
