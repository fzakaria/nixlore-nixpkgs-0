From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 11:56:49 +0000
Message-ID: <547296.rc4454327221@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc4454317939@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc4454317939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4454327221
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +            util-linux # flock, ionice, mountpoint
> +            vgmstream # vgmstream-cli
> +            xdg-utils # xdg-open, xdg-mime, xdg-settings
> +          ]
> +        }"
> +    )
> +    wrapQtApp $out/bin/amethyst-mod-manager ''${makeWrapperArgs[@]}
> +    wrapProgram $out/bin/amethyst-mod-manager-cli ''${makeWrapperArgs[@]}

(if proper quoting here causes issues, that usually means some inputs to `makeWrapperArgs` are themselves malformed)
