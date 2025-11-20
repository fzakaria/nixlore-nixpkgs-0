From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlogue: init at 0.3.0
Date: Thu, 20 Nov 2025 14:14:08 +0000
Message-ID: <463356.rc2546229029@nixpkgs.nixlore.dev>
In-Reply-To: <463356.patch.3d7eae5f0f5e@nixpkgs.nixlore.dev>
References: <463356@nixpkgs.nixlore.dev> <463356.patch.3d7eae5f0f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463356#discussion_r2546229029
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlogue/package.nix b/pkgs/by-name/gi/gitlogue/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cargoHash = "sha256-j8h+EI+vOf8nN69ROFiwuUBRi84T/QdhbdMpAMupkoM=";
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A cinematic Git commit replay tool for the terminal";

```suggestion
    description = "Cinematic Git commit replay tool for the terminal";
```
