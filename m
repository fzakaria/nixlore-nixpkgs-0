From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_[Backport_release-25.11]_transmission=5F4:_4.0.?= =?utf-8?q?6_=E2=86=92_4.1.0?=
Date: Wed, 04 Mar 2026 07:23:42 +0000
Message-ID: <490130.c3995774420@nixpkgs.nixlore.dev>
In-Reply-To: <490130@nixpkgs.nixlore.dev>
References: <490130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490130#issuecomment-3995774420
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge also broke NixOS tests for transmission, in case anyone cares about those:
https://hydra.nixos.org/build/323076386
(I re-checked locally, including that revert would fix it.)
