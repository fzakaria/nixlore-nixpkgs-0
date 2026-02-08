From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sun, 08 Feb 2026 03:52:28 +0000
Message-ID: <464258.rc2778461572@nixpkgs.nixlore.dev>
In-Reply-To: <464258.patch.6f33da558e15@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.patch.6f33da558e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2778461572
X-GitHub-Login: SuperSandro2000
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

```suggestion
    platforms = cups.meta.platforms;
```
