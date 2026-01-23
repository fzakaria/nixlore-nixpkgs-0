From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.0.0-unstable-2025-01-09 -> 9.3.0
Date: Fri, 23 Jan 2026 23:09:04 +0000
Message-ID: <483176.rc2723144039@nixpkgs.nixlore.dev>
In-Reply-To: <483176.patch.c1233277887d@nixpkgs.nixlore.dev>
References: <483176@nixpkgs.nixlore.dev> <483176.patch.c1233277887d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483176#discussion_r2723144039
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix

in #467831, @r-vdp added to `buildInputs`:

```nix
    # Needed for autoPatchShebangs when strictDeps = true
    bash
```
