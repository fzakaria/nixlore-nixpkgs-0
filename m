From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformioPackages: move packages inside to top-level
Date: Thu, 04 Sep 2025 12:18:53 +0000
Message-ID: <437191.rc2321897618@nixpkgs.nixlore.dev>
In-Reply-To: <437191.rc2321849808@nixpkgs.nixlore.dev>
References: <437191@nixpkgs.nixlore.dev> <437191.rc2321849808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437191#discussion_r2321897618
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1900,6 +1900,7 @@ mapAliases {
>    pio = throw "pio has been removed due to lack of upstream maintenance"; # Added 2025-01-25
>    pipewire_0_2 = throw "pipewire_0_2 has been removed as it is outdated and no longer used"; # Added 2024-07-28
>    pipewire-media-session = throw "pipewire-media-session is no longer maintained and has been removed. Please use Wireplumber instead.";
> +  platformioPackages = throw "platformioPackages was removed and its packages where moved to toplevel"; # Added 2025-09-04

I think a single alias here is fine, but:

```suggestion
  platformioPackages = throw "platformioPackages was removed and its packages were moved to toplevel"; # Added 2025-09-04
```
