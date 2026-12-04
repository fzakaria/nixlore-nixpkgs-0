From: "Drew Davis" <drew@typeparameter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/channels: update gating job for nixpkgs-unstable
Date: Fri, 04 Dec 2026 15:46:03 +0000
Message-ID: <597547.patch.4bba08abdec1@nixpkgs.nixlore.dev>
In-Reply-To: <597547@nixpkgs.nixlore.dev>
References: <597547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597547/commits/4bba08abdec159f616e597ed0acaece1d4e95717
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aggregate job was renamed from `unstable` to `tested` in #574420,
and the jobset is now `nixpkgs/unstable` instead of `nixpkgs/trunk`.

(cherry picked from commit 7452cc1ea4d942bdf8c7c66bbeb5c1d6fd58025d)
---
 doc/channels.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/channels.chapter.md b/doc/channels.chapter.md
index 1b6b28a4382d..07a4e11ecdd3 100644
--- a/doc/channels.chapter.md
+++ b/doc/channels.chapter.md
@@ -13,12 +13,12 @@ Both `nixos-unstable` and `nixpkgs-unstable` follow the `master` branch of the
 nixpkgs repository, although both do lag the `master` branch by generally
 [a couple of days](https://status.nixos.org/). Updates to a channel are
 distributed as soon as all tests for that channel pass, e.g.
-[this table](https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents)
+[this table](https://hydra.nixos.org/job/nixpkgs/unstable/tested#tabs-constituents)
 shows the status of tests for the `nixpkgs-unstable` channel.
 
 The tests are conducted by a cluster called [Hydra](https://nixos.org/hydra/),
 which also builds binary packages from the Nix expressions in Nixpkgs for
-`x86_64-linux`, `aarch64-linux`, `x86_64-darwin` and `aarch64-darwin`.
+`x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`.
 The binaries are made available via a [binary cache](https://cache.nixos.org).
 
 The current Nix expressions of the channels are available in the
