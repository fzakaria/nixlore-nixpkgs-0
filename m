From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vermouth: init at 1.9.7
Date: Sun, 26 Jul 2026 19:02:30 +0000
Message-ID: <545601.rc3653204237@nixpkgs.nixlore.dev>
In-Reply-To: <545601.rc3653147459@nixpkgs.nixlore.dev>
References: <545601@nixpkgs.nixlore.dev> <545601.rc3653147459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545601#discussion_r3653204237
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    ":"
> +    "${umu-launcher}/bin"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A game and app launcher for Linux - native, Windows, and retro. KDE-first, lightweight, no frills";

Sure
