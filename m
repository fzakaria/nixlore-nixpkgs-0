From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprgrass: 0.8.2-unstable-2025-10-08 -> 0.54.2
Date: Mon, 23 Mar 2026 06:12:02 +0000
Message-ID: <502329.rc2973080650@nixpkgs.nixlore.dev>
In-Reply-To: <502329.patch.882dc7ce6757@nixpkgs.nixlore.dev>
References: <502329@nixpkgs.nixlore.dev> <502329.patch.882dc7ce6757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502329#discussion_r2973080650
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "0.54.2";
>  
>    src = fetchFromGitHub {
>      owner = "horriblename";
>      repo = "hyprgrass";
> -    rev = "fdfa60d464a18ae20b7a7bc63c0d2336f37c164b";
> -    hash = "sha256-2Y2D2wuNqSldprawq8BSca90gSYSR5ZKL5ZW2YAV2F8=";
> +    rev = "hl-0.54.2";

```suggestion
    tag = "hl-0.54.2";
```

When pinning tags, `tag` should be used instead.
