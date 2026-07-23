From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia: init at 5.0.0-beta.4
Date: Thu, 23 Jul 2026 16:49:07 +0000
Message-ID: <544908.rc3639865002@nixpkgs.nixlore.dev>
In-Reply-To: <544908.patch.9cb11c26a2fc@nixpkgs.nixlore.dev>
References: <544908@nixpkgs.nixlore.dev> <544908.patch.9cb11c26a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544908#discussion_r3639865002
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    homepage = "https://github.com/noctalia-dev/noctalia";
> +    changelog = "https://github.com/noctalia-dev/noctalia/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      mit
> +      asl20 # material_color_utilities is Apache 2.0
> +    ];
> +    mainProgram = "noctalia";
> +    maintainers = with lib.maintainers; [ samiser ];

```suggestion
    maintainers = with lib.maintainers; [ samiser pyrox0 ];
```

I'd like to maintain this as well, as a noctalia user ^^
