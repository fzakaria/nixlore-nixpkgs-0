From: "Aras14HD" <aras@aras14.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] automx2: add aras14hd as a maintainer
Date: Tue, 17 Nov 2026 17:17:42 +0000
Message-ID: <589587.patch.98b5011f67c0@nixpkgs.nixlore.dev>
In-Reply-To: <589587@nixpkgs.nixlore.dev>
References: <589587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589587/commits/98b5011f67c0d743f969662b2ddb40a5b7d7d26e
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/automx2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
index 93c3bc36b659..129ce77606c1 100644
--- a/pkgs/development/python-modules/automx2/default.nix
+++ b/pkgs/development/python-modules/automx2/default.nix
@@ -40,6 +40,9 @@ buildPythonPackage rec {
     homepage = "https://rseichter.github.io/automx2/";
     changelog = "https://github.com/rseichter/automx2/blob/${version}/CHANGELOG";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = with lib.maintainers; [
+      twey
+      aras14hd
+    ];
   };
 }
