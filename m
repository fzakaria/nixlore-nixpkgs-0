From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caringcaribou: init at 0.6
Date: Thu, 19 Feb 2026 15:37:02 +0000
Message-ID: <486665.rc2828577430@nixpkgs.nixlore.dev>
In-Reply-To: <486665.patch.a1239b823a07@nixpkgs.nixlore.dev>
References: <486665@nixpkgs.nixlore.dev> <486665.patch.a1239b823a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486665#discussion_r2828577430
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caringcaribou/package.nix b/pkgs/by-name/ca/caringcaribou/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    description = "A friendly automatic security exploration tool";
> +    homepage = "https://github.com/CaringCaribou/caringcaribou";
> +    changelog = "https://github.com/CaringCaribou/caringcaribou/releases/tag/${finalAttrs.version}";
> +    mainProgram = "caringcaribou";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [
> +      lib.maintainers.RossSmyth
> +    ];

```suggestion
    maintainers = with lib.maintainers; [ RossSmyth ];
```
