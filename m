From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/35] python3Packages.aircot: fix homepage
Date: Fri, 25 Sep 2026 22:02:40 +0000
Message-ID: <566979.patch.c95c72ff41dd@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/c95c72ff41dd5310c09bc782af3b0f1afda3940d
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aircot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aircot/default.nix b/pkgs/development/python-modules/aircot/default.nix
index 7aecb9951168..9f08de388143 100644
--- a/pkgs/development/python-modules/aircot/default.nix
+++ b/pkgs/development/python-modules/aircot/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Display Ships in TAK - AIS to TAK Gateway";
-    homepage = "https://aircot.rtfd.io";
+    homepage = "https://aircot.readthedocs.io";
     changelog = "https://github.com/snstac/aircot/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ felbinger ];
