From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rainbowstream: 1.5.5 -> 1.3.7
Date: Sat, 30 Aug 2025 08:07:50 +0000
Message-ID: <438544.patch.44819d25cbb7@nixpkgs.nixlore.dev>
In-Reply-To: <438544@nixpkgs.nixlore.dev>
References: <438544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438544/commits/44819d25cbb7f0280d51b27638c20463788ff849
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rainbowstream/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rainbowstream/default.nix b/pkgs/development/python-modules/rainbowstream/default.nix
index 78ebd833a17e..925032afdcfc 100644
--- a/pkgs/development/python-modules/rainbowstream/default.nix
+++ b/pkgs/development/python-modules/rainbowstream/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage {
   pname = "rainbowstream";
-  version = "1.5.5";
+  version = "1.3.7";
   format = "setuptools";
 
   src = fetchFromGitHub {
