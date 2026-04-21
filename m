From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] fixup! fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:24 +0000
Message-ID: <512046.patch.52725b44b695@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/52725b44b695d1a00d7a50bcc6bbff5424fbd3e3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/funkwhale/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 1f9ae470d2f1..f06516d337a7 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -12,6 +12,10 @@
 
   nixosTests,
 }:
+
+# TODO funkwhale has a cli too https://dev.funkwhale.audio/funkwhale/cli
+# But it is unmaintained and doesn't support funkwhale 2.0+
+# See https://matrix.to/#/!KTdHvWFSZpRmOVSBhN:tchncs.de/$L1Eh-D4OveajI0xDg0GSeTUy53IM_yAlZ94W0bz7K7o
 let
   # Pin to 3.1.0 to match upstream poetry.lock, with >= 3.4 DB migration required
   django-oauth-toolkit' = (
