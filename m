From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onyx: init at 2.0.12
Date: Sun, 07 Sep 2025 12:28:03 +0000
Message-ID: <440913.rc2328663612@nixpkgs.nixlore.dev>
In-Reply-To: <440913.patch.f004867c7f81@nixpkgs.nixlore.dev>
References: <440913@nixpkgs.nixlore.dev> <440913.patch.f004867c7f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440913#discussion_r2328663612
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = {
> +    description = "The app for Claude Bernard University";
> +    homepage = "https://onyx-lyon1.github.io/";
> +    license = lib.licenses.gpl3;
> +    mainProgram = "Onyx";
> +    maintainers = with lib.maintainers; [ eymeric ];
> +    platforms = lib.platforms.all;

I don't think Flutter itself supports all platforms, so just leave this out
```suggestion
```
