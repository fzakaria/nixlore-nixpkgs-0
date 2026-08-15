From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Sat, 15 Aug 2026 02:09:39 +0000
Message-ID: <552415.rc3788215036@nixpkgs.nixlore.dev>
In-Reply-To: <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3788215036
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      isc
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ poz ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

is there anything here that's inherently architecture specific? i think we generally prefer lib.platforms.linux if we can get away with letting it be more neutral. at a quick glance i don't see anything that would suggest that this needs to be specifically these two, though perhaps i'm missing something.
