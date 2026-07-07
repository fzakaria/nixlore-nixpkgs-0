From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] cargo-auditable: 0.7.2 -> 0.7.5
Date: Tue, 07 Jul 2026 10:07:29 +0000
Message-ID: <535793.c4902603741@nixpkgs.nixlore.dev>
In-Reply-To: <535793@nixpkgs.nixlore.dev>
References: <535793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535793#issuecomment-4902603741
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build on aarch64-darwin.  Logs e.g. https://hydra.nixos.org/build/334421460/nixlog/4/tail

(best test atop current `staging-next-26.05` to get some binaries; I verified that reverting 87a1f6a2bd fixes the issue)  /cc PR #538950
