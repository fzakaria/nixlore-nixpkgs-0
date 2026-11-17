From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: add more mirrors
Date: Tue, 17 Nov 2026 23:58:20 +0000
Message-ID: <587166.rc4607423556@nixpkgs.nixlore.dev>
In-Reply-To: <587166.patch.31ff894c0f72@nixpkgs.nixlore.dev>
References: <587166@nixpkgs.nixlore.dev> <587166.patch.31ff894c0f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587166#discussion_r4607423556
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
> @@ -111,6 +111,8 @@ let
>          "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
>          "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
>          "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
> +        "mirror://sourceforge/project/tor-browser.mirror/16.0/tor-browser-linux-x86_64-${version}.tar.xz"

```suggestion
        # unofficial mirrors included for censorship avoidance. always ensure pinned hashes correspond to official sources, and verify signatures when updating.
        "mirror://sourceforge/project/tor-browser.mirror/16.0/tor-browser-linux-x86_64-${version}.tar.xz"
```
or something similar. same thing below.
