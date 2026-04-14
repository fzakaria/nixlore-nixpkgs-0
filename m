From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use log levels
Date: Tue, 14 Apr 2026 08:33:43 +0000
Message-ID: <491742.c4242403915@nixpkgs.nixlore.dev>
In-Reply-To: <491742@nixpkgs.nixlore.dev>
References: <491742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491742#issuecomment-4242403915
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted for now in 1d16486166a9eb27aefc7739b9c3c615bfa1345d.  This started to break the NixOS manual and I couldn't see fast how to fix it, I'm afraid.  You'll need to merge it again (including a fix for the manual).

Weirdly enough, CI does checks the manual but didn't complain here (even after recent rebase).  Either way, you can build it locally e.g. like
```bash
nix build -f nixos/release-combined.nix nixos.manual.x86_64-linux
```
