From: "Daniel Hwang" <ielminky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp-pd: fix typo in package description
Date: Tue, 12 May 2026 19:11:08 +0000
Message-ID: <519517.patch.2cbbe681b290@nixpkgs.nixlore.dev>
In-Reply-To: <519517@nixpkgs.nixlore.dev>
References: <519517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519517/commits/2cbbe681b2900d2092524d530bb8b4f7218b2783
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlp-pd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlp-pd/package.nix b/pkgs/by-name/tl/tlp-pd/package.nix
index 239a467ecd0c..c24d878bd11d 100644
--- a/pkgs/by-name/tl/tlp-pd/package.nix
+++ b/pkgs/by-name/tl/tlp-pd/package.nix
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication {
       maintainers
       license
       ;
-    description = "Power-rofiles-daemon like DBus interface for TLP";
+    description = "Power-profiles-daemon like DBus interface for TLP";
     mainProgram = "tlp-pd";
   };
 }
