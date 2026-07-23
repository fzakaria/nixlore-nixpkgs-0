From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.18 -> 1.2.21
Date: Thu, 23 Jul 2026 21:07:09 +0000
Message-ID: <513573.rc3641394344@nixpkgs.nixlore.dev>
In-Reply-To: <513573.patch.4ed9282b387e@nixpkgs.nixlore.dev>
References: <513573@nixpkgs.nixlore.dev> <513573.patch.4ed9282b387e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513573#discussion_r3641394344
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix

```suggestion
      --replace-fail pictures/strawberry.png pictures/strawberry-grey.

    # Needed until the following fix is merged:
    # https://github.com/strawberrymusicplayer/strawberry/pull/2252
    substituteInPlace tests/CMakeLists.txt \
      --replace-fail "PkgConfig::GSTREAMER_BASE" "PkgConfig::GSTREAMER_BASE PkgConfig::GSTREAMER_APP"
```
