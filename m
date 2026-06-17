From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] doc/rl-2611: Mention Ceph logs generation
Date: Wed, 17 Jun 2026 01:25:29 +0000
Message-ID: <532516.patch.ae5791c3e8c2@nixpkgs.nixlore.dev>
In-Reply-To: <532516@nixpkgs.nixlore.dev>
References: <532516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532516/commits/ae5791c3e8c2b921f08869c2f8181c6367985c47
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index c760306c0608..6c4ca96d7623 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -63,6 +63,10 @@
   Maintainers of derivations using the adapted fetchers should rely on the `drv.src.meta.identifiers.v1.purl` default identifier and can enhance their `drv.meta.identifiers.v1.purls` list once they would like to have additional identifiers.
   Maintainers using `fetchurl` for `drv.src` are urged to adapt their `drv.meta.identifiers.purlParts` for proper identification.
 
+- `services.ceph` enabled the generation of Ceph log files at `/var/log/ceph/`.
+  They were missing before because Ceph omitted logs when this directory was missing.
+  Ceph logs can grow large, so you may want to configure rotation of these logs.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
