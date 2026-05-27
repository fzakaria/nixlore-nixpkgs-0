From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetro-tui: init at 3.6.1
Date: Wed, 27 May 2026 20:33:12 +0000
Message-ID: <493620.rc3313675021@nixpkgs.nixlore.dev>
In-Reply-To: <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
References: <493620@nixpkgs.nixlore.dev> <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493620#discussion_r3313675021
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    description = "Cross-platform terminal game where tetrominos fall and stack";
> +    homepage = "https://github.com/Strophox/tetro-tui";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ gl1tchxd ];
> +    mainProgram = "tetro-tui";
> +  };
> +}

```suggestion
})
```
