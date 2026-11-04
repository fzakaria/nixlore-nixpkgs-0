From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialcraft: init at 0.4.1
Date: Wed, 04 Nov 2026 05:49:05 +0000
Message-ID: <582860.rc4464092266@nixpkgs.nixlore.dev>
In-Reply-To: <582860.patch.6986ff5d8010@nixpkgs.nixlore.dev>
References: <582860@nixpkgs.nixlore.dev> <582860.patch.6986ff5d8010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582860#discussion_r4464092266
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialcraft/package.nix b/pkgs/by-name/ma/materialcraft/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    changelog = "https://github.com/storytold/materialcraft/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.OR [
> +      lib.licenses.mit
> +      lib.licenses.asl20
> +    ];
> +    maintainers = with lib.maintainers; [ cleboost ];
> +    mainProgram = "materialcraft";
> +    platforms = rustc.meta.platforms;

```suggestion
```
`buildRustPackage` also set's this by default.
