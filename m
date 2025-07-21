From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcu: init at 1.1.119
Date: Mon, 21 Jul 2025 01:48:27 +0000
Message-ID: <427032.rc2218062101@nixpkgs.nixlore.dev>
In-Reply-To: <427032.patch.1f06af6dfa92@nixpkgs.nixlore.dev>
References: <427032@nixpkgs.nixlore.dev> <427032.patch.1f06af6dfa92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427032#discussion_r2218062101
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcu/package.nix b/pkgs/by-name/bc/bcu/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    libyaml
> +    ncurses
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "NXP i.MX remote control and power measurement tools";

missing `homepage`
