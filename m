From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: disable `brlttySupport` on darwin by default
Date: Sun, 19 Jul 2026 09:13:10 +0000
Message-ID: <543459.c5015160515@nixpkgs.nixlore.dev>
In-Reply-To: <543459@nixpkgs.nixlore.dev>
References: <543459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543459#issuecomment-5015160515
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't build anything.  I tested that this gets fixed:
```bash
nix eval -f pkgs/top-level/release.nix unstable.drvPath
```
