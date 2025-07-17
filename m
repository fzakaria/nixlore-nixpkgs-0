From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optnix: init at 0.2.0
Date: Thu, 17 Jul 2025 18:09:49 +0000
Message-ID: <426148.rc2213980455@nixpkgs.nixlore.dev>
In-Reply-To: <426148.patch.a3b6807072b8@nixpkgs.nixlore.dev>
References: <426148@nixpkgs.nixlore.dev> <426148.patch.a3b6807072b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426148#discussion_r2213980455
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optnix/package.nix b/pkgs/by-name/op/optnix/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/water-sucks/optnix";
> +    description = "A fast options searcher for Nix module systems";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ water-sucks ];

And set `mainProgram`
```suggestion
    maintainers = with lib.maintainers; [ water-sucks ];
    mainProgram = "optnix";
```
