From: "Dr. Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/49] nixos/firewall: add change to 26.11 release notes
Date: Mon, 07 Sep 2026 21:09:42 +0000
Message-ID: <561035.patch.81b667462e0e@nixpkgs.nixlore.dev>
In-Reply-To: <561035@nixpkgs.nixlore.dev>
References: <561035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561035/commits/81b667462e0ef07471dd56fdceab0a8ed3f80b35
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2bfdc1e6b150..b42271fbab4a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -319,3 +319,6 @@
 - `nix` now supports running in "daemonless" mode by setting `nix.daemon.enable = false`. Under this mode all store operations must go through the [local store type](https://nix.dev/manual/nix/latest/store/types/local-store), which typically requires root permissions.
 
 - [Hister](https://github.com/asciimoo/hister), a web history service offering blazing fast, content-based search across visited websites. Available as [services.hister](#opt-services.hister.enable).
+
+- The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
+  If your environment requires strict reverse path filtering, you must now explicitly configure it with `networking.firewall.checkReversePath = "strict";`.
