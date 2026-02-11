From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfakexinerama: rename from libfakeXinerama
Date: Wed, 11 Feb 2026 04:32:47 +0000
Message-ID: <488483.r3782764764@nixpkgs.nixlore.dev>
In-Reply-To: <488483@nixpkgs.nixlore.dev>
References: <488483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488483#pullrequestreview-3782764764
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ grep -R libfakeXinerama nixpkgs/
nixpkgs/pkgs/by-name/li/libfakexinerama/package.nix:    url = "https://www.xpra.org/src/libfakeXinerama-${finalAttrs.version}.tar.bz2";
nixpkgs/pkgs/by-name/li/libfakexinerama/package.nix:    $CC -O2 -Wall fakeXinerama.c -fPIC -o libfakeXinerama.so.1.0 -shared
nixpkgs/pkgs/by-name/li/libfakexinerama/package.nix:    install -Dm555 libfakeXinerama.so.1.0 -t "$out/lib"
nixpkgs/pkgs/by-name/li/libfakexinerama/package.nix:    ln -s libfakeXinerama.so.1.0 "$out/lib/libXinerama.so.1.0"
nixpkgs/pkgs/top-level/aliases.nix:  libfakeXinerama = warnAlias "'libfakeXinerama' has been renamed to 'libfakexinerama'" libfakexinerama; # Added 2026-02-08
```

👍

Reviewed-by: numinit <numinit@users.noreply.github.com>
