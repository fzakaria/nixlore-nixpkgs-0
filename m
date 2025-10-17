From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Fri, 17 Oct 2025 12:05:09 +0000
Message-ID: <448839.c3415268787@nixpkgs.nixlore.dev>
In-Reply-To: <448839@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#issuecomment-3415268787
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I believe~ this merge blocked the channels via
https://hydra.nixos.org/build/310233987/nixlog/1/tail

Reproduce e.g. by
```bash
nix build -f pkgs/top-level/release.nix release-checks
```
