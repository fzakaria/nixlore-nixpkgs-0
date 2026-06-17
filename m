From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 19:39:30 +0000
Message-ID: <532525.rc3430964716@nixpkgs.nixlore.dev>
In-Reply-To: <532525.patch.24bb25318272@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev> <532525.patch.24bb25318272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525#discussion_r3430964716
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rh/package.nix b/pkgs/by-name/rh/rh/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      mit
> +      asl20
> +    ];
> +    maintainers = with maintainers; [ bkaney ];
> +    mainProgram = "rh";
> +    platforms = platforms.all;
> +  };
> +}

```suggestion
})
```
for finalAttrs
