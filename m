From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sun, 08 Feb 2026 19:30:36 +0000
Message-ID: <464258.rc2779725739@nixpkgs.nixlore.dev>
In-Reply-To: <464258.rc2778461572@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.rc2778461572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2779725739
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-printer/package.nix b/pkgs/by-name/ro/rollo-printer/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "CUPS driver for Rollo label printers";
> +    homepage = "https://www.rollo.com/driver-linux/";
> +    license = with lib.licenses; gpl3Plus;
> +    maintainers = with lib.maintainers; [ shymega ];
> +    platforms = lib.platforms.all;

_This_ is a really good idea. I've applied it. Should've thought of this.
