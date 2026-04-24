From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.51.0 -> 0.54.0
Date: Fri, 24 Apr 2026 17:01:02 +0000
Message-ID: <512512.rc3139196559@nixpkgs.nixlore.dev>
In-Reply-To: <512512.patch.9ba420f4f894@nixpkgs.nixlore.dev>
References: <512512@nixpkgs.nixlore.dev> <512512.patch.9ba420f4f894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512512#discussion_r3139196559
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -51,28 +55,34 @@ let
> [...]
>    src = fetchFromGitLab {
>      domain = "gitlab.gnome.org";
>      group = "World";
>      owner = "Phosh";
>      repo = "phosh";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-bM1eKa5/aBjAHOFYyqjs6pLmr3R/WoK3590yGiLVNM4=";
> +    hash = "sha256-cb1xf6PsQKXBrFruyJyogvdrNjJhmrGK+3+qqJhcioo=";

I got a different hash for phosh:
```
sha256-gByZRyUe17JY5imgtRdubJl1VH1JxlzmDQkHOtEIvj8=
```

Once I changed that I was able to build and test phosh on one of my devices. Thank you for the update!
