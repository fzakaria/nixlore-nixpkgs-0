From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sun, 01 Mar 2026 02:32:26 +0000
Message-ID: <474696.rc2868241123@nixpkgs.nixlore.dev>
In-Reply-To: <474696.rc2830402705@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.rc2830402705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r2868241123
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/emulator.nix b/pkgs/by-name/sh/shadps4/emulator.nix
> @@ -0,0 +1,160 @@
> [...]
> +      extraArgs = [
> +        "--version-regex"
> +        "v\\.(.*)"
> +      ];
> +    };
> +  };
> +
> +  meta.platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86_64;

They exist here: https://github.com/NixOS/nixpkgs/pull/474696/changes#diff-194d2f80e087120239d4842ab08c186cbf450b807c5fedafa43f53b3cc0a6f56R116
