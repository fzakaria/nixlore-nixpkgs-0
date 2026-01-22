From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/release-notes: add proton-vpn and proton-vpn-daemon
Date: Thu, 22 Jan 2026 02:37:28 +0000
Message-ID: <482519.patch.0dba458d5604@nixpkgs.nixlore.dev>
In-Reply-To: <482519@nixpkgs.nixlore.dev>
References: <482519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482519/commits/0dba458d5604bbbfa8854f9c1663daa11249da4b
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index eba4e051f8cd..2e9c64503662 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -148,6 +148,8 @@
 
 - Added `dell-bios-fan-control` package and service.
 
+- The `services.proton-vpn` and `services.proton-vpn-daemon` NixOS modules have been added to facilitate declarative management of the Proton VPN Linux client and its background daemon.
+
 - `openrgb` was updated to 1.0rc2, which now uses Plugin API version 4.
   Some existing OpenRGB plugins may be incompatible or require updates.
 
