From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Tue, 10 Mar 2026 00:22:52 +0000
Message-ID: <464258.rc2908619455@nixpkgs.nixlore.dev>
In-Reply-To: <464258.rc2908536796@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.rc2908536796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2908619455
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-printer/package.nix b/pkgs/by-name/ro/rollo-printer/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "CUPS driver for Rollo label printers";
> +    homepage = "https://www.rollo.com/driver-linux/";
> +    license = with lib.licenses; gpl3Plus;
> +    maintainers = with lib.maintainers; [ shymega ];
> +    platforms = cups.meta.platforms;

Good shout!
