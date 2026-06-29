From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages are pinned to a vulnerable version of pnpm
Date: Mon, 29 Jun 2026 22:04:47 +0000
Message-ID: <536623.c4837624510@nixpkgs.nixlore.dev>
In-Reply-To: <536623@nixpkgs.nixlore.dev>
References: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623#issuecomment-4837624510
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from a simple grep I can see that on master the following packages still mention pnpm_10_29_2

```
$ grep -r --files-with-matches "pnpm_10_29_2" pkgs/by-name
pkgs/by-name/ch/cherry-studio/package.nix
pkgs/by-name/gi/gitify/package.nix
pkgs/by-name/le/legcord/package.nix
pkgs/by-name/vi/vikunja-desktop/package.nix
```
