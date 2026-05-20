From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: init at 1.0.0
Date: Wed, 20 May 2026 13:15:05 +0000
Message-ID: <522045.rc3274198235@nixpkgs.nixlore.dev>
In-Reply-To: <522045.rc3271916327@nixpkgs.nixlore.dev>
References: <522045@nixpkgs.nixlore.dev> <522045.rc3271916327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522045#discussion_r3274198235
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -13,113 +13,117 @@
> [...]
> -      taranarmo
> -      caverav
> -    ];
> -    platforms = lib.platforms.all;
> -    mainProgram = "gemini";
> -  };
> -})
> +lib.warn

I've done this PR: #522229
