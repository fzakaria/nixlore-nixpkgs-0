From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrandr-invert-colors: fix build and use current best practices.
Date: Sat, 27 Sep 2025 07:56:02 +0000
Message-ID: <442653.rc2383979451@nixpkgs.nixlore.dev>
In-Reply-To: <442653.patch.c7c97059256d@nixpkgs.nixlore.dev>
References: <442653@nixpkgs.nixlore.dev> <442653.patch.c7c97059256d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442653#discussion_r2383979451
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrandr-invert-colors/package.nix b/pkgs/by-name/xr/xrandr-invert-colors/package.nix
> @@ -3,33 +3,39 @@
> [...]
> +    install -Dm755 xrandr-invert-colors $out/bin
> +    runHook postInstall
>    '';
>  
> -  meta = with lib; {
> -    description = "Inverts the colors of your screen";
> +  meta = {
> +    description = "inverts colors on all screens, using Xrand";

```suggestion
    description = "Invert colors on all screens using XRandR";
```

https://github.com/NixOS/nixpkgs/blob/91ec9abc4e877f74baa8732c7f70013b3ff77446/pkgs/README.md?plain=1#L492-L494
