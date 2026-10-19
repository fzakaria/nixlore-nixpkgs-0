From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 14.10 -> 15.0
Date: Mon, 19 Oct 2026 21:08:55 +0000
Message-ID: <574831.c6277367859@nixpkgs.nixlore.dev>
In-Reply-To: <574831@nixpkgs.nixlore.dev>
References: <574831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574831#issuecomment-6277367859
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to @vacy this solves #556499
update:
does not seem to be fixed:
```
~/nixpkgs nix-shell -p smartmontools
[nix-shell:~/nixpkgs]$ /nix/store/r5hpnjczda5q90db0dkn8kbjh0x1a6h3-snapraid-15.0/bin/snapraid smart
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
Cannot find smartctl.
```

PR is sound
