From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Tue, 28 Apr 2026 21:38:34 +0000
Message-ID: <514526.rc3157380756@nixpkgs.nixlore.dev>
In-Reply-To: <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3157380756
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  derivationArgs = {
> +    __structuredAttrs = true;
> +    strictDeps = true;
> +
> +    nativeBuildInputs = [ copyDesktopItems ];
> +    desktopItems = lib.singleton (makeDesktopItem {
> +      name = "hytale-launcher";

```suggestion
      name = "com.hypixel.HytaleLauncher";
```

This will prevent duplicate .desktop entries showing in launchers once the flatpak is installed.
