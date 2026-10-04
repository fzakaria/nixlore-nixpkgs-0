From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-themes: 2.4.1 -> 2.4.2
Date: Sun, 04 Oct 2026 01:00:31 +0000
Message-ID: <570011.patch.462bb270eb57@nixpkgs.nixlore.dev>
In-Reply-To: <570011@nixpkgs.nixlore.dev>
References: <570011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570011/commits/462bb270eb571a7ff4648a9ccd9ff9eedac6b0de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-themes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-themes/package.nix b/pkgs/by-name/mi/mint-themes/package.nix
index 7759315a41c5..56ca819b8765 100644
--- a/pkgs/by-name/mi/mint-themes/package.nix
+++ b/pkgs/by-name/mi/mint-themes/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mint-themes";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-themes";
     rev = version;
-    hash = "sha256-cpvWxUTDOfGVK0ZE75ghSB8LVwA8NqWPispXA+E32C4=";
+    hash = "sha256-LbfqgWGroiyUFmZBF/JA1EB1DMTCgAt3gIGWkL+B5jI=";
   };
 
   nativeBuildInputs = [
