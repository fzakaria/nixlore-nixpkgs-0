From: "dark-siders" <dark-siders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portprotonqt: init at 1.5.0
Date: Wed, 04 Nov 2026 17:53:48 +0000
Message-ID: <575244.rc4471215522@nixpkgs.nixlore.dev>
In-Reply-To: <575244.rc4442897176@nixpkgs.nixlore.dev>
References: <575244@nixpkgs.nixlore.dev> <575244.rc4442897176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575244#discussion_r4471215522
X-GitHub-Login: dark-siders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portprotonqt/package.nix b/pkgs/by-name/po/portprotonqt/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +      requests
> +      tqdm
> +      vdf
> +      websocket-client
> +    ]
> +  );
> +
> +  steam-run = steam.run-free;

Done, switched to the `steam-run-free` alias and dropped the `steam-run = steam.run-free;` let-binding. Thanks for the pointer.
