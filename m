From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleur: init at 0.0.6
Date: Wed, 15 Apr 2026 18:14:59 +0000
Message-ID: <510217.rc3088511733@nixpkgs.nixlore.dev>
In-Reply-To: <510217.patch.302c6e2e18a7@nixpkgs.nixlore.dev>
References: <510217@nixpkgs.nixlore.dev> <510217.patch.302c6e2e18a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510217#discussion_r3088511733
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [
> +      orzklv
> +      bahrom04
> +      wolfram444
> +     mainProgram = "bleur";
> +    ];

```suggestion
    maintainers = with lib.maintainers; [
      orzklv
      bahrom04
      wolfram444
    ];
    mainProgram = "bleur";
```
oops, i screwed up the spacing and the bracket 🤡
