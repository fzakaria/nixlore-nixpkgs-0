From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gyb: 1.82 -> 1.95
Date: Fri, 29 Aug 2025 13:42:33 +0000
Message-ID: <438264.patch.99f608a8e2d2@nixpkgs.nixlore.dev>
In-Reply-To: <438264@nixpkgs.nixlore.dev>
References: <438264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438264/commits/99f608a8e2d2099b08debc9d9cd0951ba645dc31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gy/gyb/package.nix b/pkgs/by-name/gy/gyb/package.nix
index ce093a3f302a..e214204f5ce6 100644
--- a/pkgs/by-name/gy/gyb/package.nix
+++ b/pkgs/by-name/gy/gyb/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gyb";
-  version = "1.82";
+  version = "1.95";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "GAM-team";
     repo = "got-your-back";
     tag = "v${version}";
-    hash = "sha256-eKeT2tVBK2DcTOEC6Tvo+igPXPOD1wy66+kr0ltnMIU=";
+    hash = "sha256-WCM+8Qvu8EF5gC5BSEbkqcyITIiHELFp1RP+Oko4MRE=";
   };
 
   dependencies = with python3.pkgs; [
