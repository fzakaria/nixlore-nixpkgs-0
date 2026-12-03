From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iets: init at 0.3.0
Date: Thu, 03 Dec 2026 10:18:07 +0000
Message-ID: <597008.rc4783159884@nixpkgs.nixlore.dev>
In-Reply-To: <597008.patch.405fbd56680b@nixpkgs.nixlore.dev>
References: <597008@nixpkgs.nixlore.dev> <597008.patch.405fbd56680b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597008#discussion_r4783159884
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/iets/package.nix b/pkgs/by-name/ie/iets/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fast Nix evaluator and remote-build client in Rust";
> +    homepage = "https://github.com/numtide/iets";
> +    changelog = "https://github.com/numtide/iets/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.lgpl21Only;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];

```suggestion
    maintainers = with lib.maintainers; [ GaetanLepage mic92 ];
```
