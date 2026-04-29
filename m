From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Wed, 29 Apr 2026 07:19:27 +0000
Message-ID: <514526.rc3159218014@nixpkgs.nixlore.dev>
In-Reply-To: <514526.rc3157384351@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.rc3157384351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3159218014
X-GitHub-Login: dtomvan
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

So obviously I get a `.dmg` from upstream: https://launcher.hytale.com/builds/release/darwin/arm64/hytale-launcher-latest.dmg but I don't really know if we can install those in an automated fashion... We'd need someone with actual macos experience/knowledge to help us with that. I hope we could just do `cd $(mktemp -d); undmg $hytaleDmg; cp -r *.app /Applications`...
