From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2026-09-24 -> 2.0.0-unstable-2026-10-07
Date: Sat, 31 Oct 2026 22:35:03 +0000
Message-ID: <571659.rc4433550789@nixpkgs.nixlore.dev>
In-Reply-To: <571659.patch.33505a71acf9@nixpkgs.nixlore.dev>
References: <571659@nixpkgs.nixlore.dev> <571659.patch.33505a71acf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571659#discussion_r4433550789
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix

```suggestion
        install -Dm644 -t $out/share/ pdf_viewer/{keys,prefs}.config
```
Since https://github.com/ahrm/sioyek/commit/a539d49409409723917002e2b7c20f943fe86728 the default configs are in `/share/sioyek` instead of `/etc/sioyek`.
Without this change, sioyek would start with no keybindings whatsoever.
