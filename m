From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libpulse: 0.7 -> 0.7.1
Date: Thu, 25 Jun 2026 01:27:01 +0000
Message-ID: <535116.patch.6837dcd0daab@nixpkgs.nixlore.dev>
In-Reply-To: <535116@nixpkgs.nixlore.dev>
References: <535116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535116/commits/6837dcd0daab682c91ffec75b782db2d7ff6b845
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libpulse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libpulse/default.nix b/pkgs/development/python-modules/libpulse/default.nix
index 3b07c0116fbc..272593c104b4 100644
--- a/pkgs/development/python-modules/libpulse/default.nix
+++ b/pkgs/development/python-modules/libpulse/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "libpulse";
-  version = "0.7";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "xdegaye";
     repo = "libpulse";
     tag = finalAttrs.version;
-    hash = "sha256-JxWJaD/9WxvF/lajWWot10/urqGktr4JGGOJRNhbPjk=";
+    hash = "sha256-y5X7Qld/dLwQYfzEqNYn9IiY/JwJ1TUIX0643m564LE=";
   };
 
   postPatch = ''
