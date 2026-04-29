From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Wed, 29 Apr 2026 07:27:37 +0000
Message-ID: <514526.rc3159254231@nixpkgs.nixlore.dev>
In-Reply-To: <514526.rc3157380756@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev> <514526.rc3157380756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#discussion_r3159254231
X-GitHub-Login: dtomvan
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

Good catch, thanks!
