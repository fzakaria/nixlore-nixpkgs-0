From: "alexandre-ros" <alexandre-ros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.35
Date: Sun, 09 Nov 2025 15:31:45 +0000
Message-ID: <459992.rc2508123041@nixpkgs.nixlore.dev>
In-Reply-To: <459992.rc2507946822@nixpkgs.nixlore.dev>
References: <459992@nixpkgs.nixlore.dev> <459992.rc2507946822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459992#discussion_r2508123041
X-GitHub-Login: alexandre-ros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Websocket server that provides a unified protocol for accessing SNES (or SNES emulators) software";
> +    license = lib.licenses.gpl3Plus;
> +    homepage = "https://skarsnik.github.io/QUsb2snes/";
> +    maintainers = with lib.maintainers; [ alexland7219 ];

Thanks for all the help. Since the package is not buildable on darwin (MacOS), the platform darwin should be included in the badPlatforms list, right?
