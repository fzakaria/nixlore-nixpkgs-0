From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Tue, 28 Apr 2026 21:39:23 +0000
Message-ID: <514526.rc3157384351@nixpkgs.nixlore.dev>
In-Reply-To: <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.patch.68aad6082fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3157384351
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +        karol-broda
> +        liquidnya
> +        dtomvan
> +      ];
> +      mainProgram = "hytale-launcher";
> +      platforms = [
> +        "x86_64-linux"
> +        "aarch64-darwin"

```suggestion
```

 You only download the 64 bit linux flatpak so this would either need to be removed or the script be edited to download the darwin version too
