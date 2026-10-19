From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapraid: Cannot find smartctl
Date: Mon, 19 Oct 2026 21:29:18 +0000
Message-ID: <556499.c6277730919@nixpkgs.nixlore.dev>
In-Reply-To: <556499@nixpkgs.nixlore.dev>
References: <556499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556499#issuecomment-6277730919
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does not seem like it:
```
~/nixpkgs nix-shell -p smartmontools
[nix-shell:~/nixpkgs]$ /nix/store/r5hpnjczda5q90db0dkn8kbjh0x1a6h3-snapraid-15.0/bin/snapraid smart
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
```
