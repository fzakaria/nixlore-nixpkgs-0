From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] battery-toolkit: init at 1.8
Date: Mon, 01 Dec 2025 03:04:47 +0000
Message-ID: <466274.rc2575487656@nixpkgs.nixlore.dev>
In-Reply-To: <466274.patch.0e045b23e59f@nixpkgs.nixlore.dev>
References: <466274@nixpkgs.nixlore.dev> <466274.patch.0e045b23e59f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466274#discussion_r2575487656
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/battery-toolkit/package.nix b/pkgs/by-name/ba/battery-toolkit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      Features include setting upper and lower charge limits, disabling the power adapter,
> +      and manual control over charging state.
> +    '';
> +    homepage = "https://github.com/mhaeuser/Battery-Toolkit";
> +    changelog = "https://github.com/mhaeuser/Battery-Toolkit/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ shgew ];
> +    platforms = lib.platforms.darwin;

```suggestion
    platforms = [ "aarch64-darwin" ];
```
