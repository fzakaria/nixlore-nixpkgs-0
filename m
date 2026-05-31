From: "Strophox" <Strophox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetro-tui: init at 3.6.1
Date: Sun, 31 May 2026 11:14:42 +0000
Message-ID: <493620.rc3330118651@nixpkgs.nixlore.dev>
In-Reply-To: <493620.rc3220492714@nixpkgs.nixlore.dev>
References: <493620@nixpkgs.nixlore.dev> <493620.rc3220492714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493620#discussion_r3330118651
X-GitHub-Login: Strophox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      ];
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A cross-platform terminal game where tetrominos fall and stack";

I'll go ahead and steal this one for myself. ;)
