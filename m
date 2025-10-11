From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: 3.1.1 -> 3.2.2
Date: Sat, 11 Oct 2025 00:04:25 +0000
Message-ID: <439667.rc2422298047@nixpkgs.nixlore.dev>
In-Reply-To: <439667.patch.d3256e3e9c76@nixpkgs.nixlore.dev>
References: <439667@nixpkgs.nixlore.dev> <439667.patch.d3256e3e9c76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439667#discussion_r2422298047
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/default.nix b/pkgs/games/shattered-pixel-dungeon/default.nix

```suggestion
  patches = [ ];
```
`nix fmt` or adding the space should fix the lint error
