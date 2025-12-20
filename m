From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resterm: init at 0.12.0
Date: Sat, 20 Dec 2025 12:46:58 +0000
Message-ID: <472621.rc2637097175@nixpkgs.nixlore.dev>
In-Reply-To: <472621.patch.bfe8aa34fe27@nixpkgs.nixlore.dev>
References: <472621@nixpkgs.nixlore.dev> <472621.patch.bfe8aa34fe27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472621#discussion_r2637097175
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resterm/package.nix b/pkgs/by-name/re/resterm/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Terminal-based REST client";
> +    homepage = "https://github.com/unkn0wn-root/resterm";
> +    mainProgram = "resterm";
> +    license = lib.licenses.asl20;
> +    platforms = with lib.platforms; linux ++ darwin;

From the project README, it should also support windows, so you can add it as an available platform.

```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ windows;
```
