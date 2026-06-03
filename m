From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman-game: build for Linux too, not just Darwin
Date: Wed, 03 Jun 2026 22:33:43 +0000
Message-ID: <527746.rc3352314123@nixpkgs.nixlore.dev>
In-Reply-To: <527746.patch.94bb01d2747b@nixpkgs.nixlore.dev>
References: <527746@nixpkgs.nixlore.dev> <527746.patch.94bb01d2747b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527746#discussion_r3352314123
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacman-game/package.nix b/pkgs/by-name/pa/pacman-game/package.nix

```suggestion
strictDeps = true;
__structuredAttrs = true;
```
