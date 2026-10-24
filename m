From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciipat: init at 1.7.0
Date: Sat, 24 Oct 2026 08:22:30 +0000
Message-ID: <578155.rc4366519564@nixpkgs.nixlore.dev>
In-Reply-To: <578155.patch.c6a239a6ba0a@nixpkgs.nixlore.dev>
References: <578155@nixpkgs.nixlore.dev> <578155.patch.c6a239a6ba0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578155#discussion_r4366519564
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciipat/package.nix b/pkgs/by-name/as/asciipat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    description = "An ASCII terminal game inspired by Moon Patrol";
> +    homepage = "https://github.com/msokalski/ascii-patrol";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "asciipat";
> +    maintainers = with lib.maintainers; [ Joey574 ];
> +  };
> +}

```diff
-}
+})
```
