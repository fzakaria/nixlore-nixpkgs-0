From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 20 Feb 2026 22:27:41 +0000
Message-ID: <479368.rc2835346382@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2835346382
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix

As far as I can see. there is no upstream license given and the devs have replied saying they are not allowing repacking and redistributing their software. So I think this should be changed to `lib.licenses.unfree` per [nixpkgs/pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes).

> meta.license must be set and match the upstream license.
If there is no upstream license, meta.license should default to lib.licenses.unfree.
If in doubt, try to contact the upstream developers for clarification.

```suggestion
      license = lib.licenses.unfree;
```
