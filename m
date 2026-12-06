From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypyllant: 0.9.18 -> 0.9.19
Date: Sun, 06 Dec 2026 08:39:35 +0000
Message-ID: <598252.patch.414be3c673ee@nixpkgs.nixlore.dev>
In-Reply-To: <598252@nixpkgs.nixlore.dev>
References: <598252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598252/commits/414be3c673ee93ded436051f161b3a59cc49f75d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypyllant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypyllant/default.nix b/pkgs/development/python-modules/mypyllant/default.nix
index 06a6811b118a..42a450dfcfc0 100644
--- a/pkgs/development/python-modules/mypyllant/default.nix
+++ b/pkgs/development/python-modules/mypyllant/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mypyllant";
-  version = "0.9.18";
+  version = "0.9.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "signalkraft";
     repo = "myPyllant";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wLdyajxakYvO27DOmWNk9QnGdprdKnQNZHKPFQg0yM8=";
+    hash = "sha256-keY3pnfWB6e+cCSGeX0BS6lvYYEA5e7hdhlZM3rPCkI=";
   };
 
   build-system = [
