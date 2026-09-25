From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/doc/rl-2611: mention OVN module
Date: Fri, 25 Sep 2026 02:37:43 +0000
Message-ID: <566699.patch.de7f5963fd56@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/de7f5963fd566f2ebc8a76911fed20625939d299
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6-sol high
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 9f2d75ed67d1..0eb140cdd47f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -65,6 +65,10 @@
 - [dufs](https://github.com/sigoden/dufs), a file server with WebDAV support,
   is available through [services.dufs](#opt-services.dufs.enable).
 
+- [OVN](#module-services-ovn) can now be configured through `services.ovn`.
+  The module supports standalone and Raft northbound and southbound databases,
+  `ovn-northd`, and multiple controller instances per host.
+
 - [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), setcap wrapper for `btrfs-heatmap` package, a visualizer of how a btrfs filesystem is using the underlying disk space of the block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable)
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
