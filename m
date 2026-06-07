From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skeditor: 2.9.3 -> 3.0.0-alpha.12
Date: Sun, 07 Jun 2026 17:10:23 +0000
Message-ID: <529201.patch.9c8ad67067e1@nixpkgs.nixlore.dev>
In-Reply-To: <529201@nixpkgs.nixlore.dev>
References: <529201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529201/commits/9c8ad67067e10472e55f599cc1dc12d66e1b06a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skeditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
index 66b0cd9d9f3f..cae74e1bddac 100644
--- a/pkgs/by-name/sk/skeditor/package.nix
+++ b/pkgs/by-name/sk/skeditor/package.nix
@@ -9,13 +9,13 @@
 }:
 buildDotnetModule rec {
   pname = "skeditor";
-  version = "2.9.3";
+  version = "3.0.0-alpha.12";
 
   src = fetchFromGitHub {
     owner = "skeditorteam";
     repo = "skeditor";
     rev = "v${version}";
-    hash = "sha256-KC9s9FE/6te8JnLcSBZNQ05DpKFG7jT6eHDS6OWsOBU=";
+    hash = "sha256-+HuwXDpGMFGLRvLX1Q/TyNr4Nga20g09T7+4W2HRCM4=";
   };
 
   projectFile = "SkEditor/SkEditor.csproj";
