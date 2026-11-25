From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pot: add stephen-huan as maintainer
Date: Wed, 25 Nov 2026 08:16:12 +0000
Message-ID: <592921.patch.f904f892c167@nixpkgs.nixlore.dev>
In-Reply-To: <592921@nixpkgs.nixlore.dev>
References: <592921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592921/commits/f904f892c16733439412d64918c5629b2329ba00
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pot/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
index c74d97dde7a9..b5a3c615dac0 100644
--- a/pkgs/development/python-modules/pot/default.nix
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -147,6 +147,9 @@ buildPythonPackage (finalAttrs: {
     downloadPage = "https://github.com/PythonOT/POT";
     changelog = "https://github.com/PythonOT/POT/blob/${finalAttrs.src.tag}/RELEASES.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yl3dy ];
+    maintainers = with lib.maintainers; [
+      yl3dy
+      stephen-huan
+    ];
   };
 })
