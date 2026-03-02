From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_[Backport_release-25.11]_transmission=5F4:_4.0.?= =?utf-8?q?6_=E2=86=92_4.1.0?=
Date: Mon, 02 Mar 2026 10:59:52 +0000
Message-ID: <490130.c3983661435@nixpkgs.nixlore.dev>
In-Reply-To: <490130@nixpkgs.nixlore.dev>
References: <490130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490130#issuecomment-3983661435
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These regressed build on *-darwin:
https://hydra.nixos.org/eval/1823250#tabs-now-fail

And now they're blocking the `nixpkgs-25.11-darwin` channel:
https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/darwin-tested#tabs-constituents
