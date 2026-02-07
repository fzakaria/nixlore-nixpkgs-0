From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 07 Feb 2026 07:56:58 +0000
Message-ID: <464258.rc2777234594@nixpkgs.nixlore.dev>
In-Reply-To: <464258.r3766588343@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.r3766588343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2777234594
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-cups-driver/package.nix b/pkgs/by-name/ro/rollo-cups-driver/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "CUPS driver for Rollo label printers";
> +    homepage = "https://www.rollo.com/driver-linux/";
> +    license = with lib.licenses; gpl3Plus;
> +    maintainers = with lib.maintainers; [ shymega ];
> +    platforms = [

Maybe we should expand the `platforms`?  I just successfully compiled it with `pkgsCross.x86_64-freebsd.rollo-cups-driver` (on my `x86_64-linux` machine).  Not sure if `lib.platforms.all` is too much, but even `lib.platforms.linux` seems to little.
