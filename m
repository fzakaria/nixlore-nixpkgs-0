From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gharial: init at 0.2.1
Date: Sun, 14 Jun 2026 11:06:01 +0000
Message-ID: <525676.rc3409431887@nixpkgs.nixlore.dev>
In-Reply-To: <525676.patch.03b7aacfcee1@nixpkgs.nixlore.dev>
References: <525676@nixpkgs.nixlore.dev> <525676.patch.03b7aacfcee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525676#discussion_r3409431887
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gharial/package.nix b/pkgs/by-name/gh/gharial/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      mit # or
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ gusahlg ];
> +    mainProgram = "gharial";
> +    platforms = lib.platforms.linux;
> +  };
> +}

```suggestion
})
```
