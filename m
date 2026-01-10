From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: reconfigure build system
Date: Sat, 10 Jan 2026 12:34:53 +0000
Message-ID: <469356.r3646777675@nixpkgs.nixlore.dev>
In-Reply-To: <469356@nixpkgs.nixlore.dev>
References: <469356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469356#pullrequestreview-3646777675
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.  I also checked bootstrap atop master
```bash
nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-unknown-linux-gnu.test
```
(it gets broken somewhere in `master..staging`, apparently)

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
