From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iqtree: 3.0.1 -> 3.1.3
Date: Fri, 13 Mar 2026 07:34:57 +0000
Message-ID: <499491.patch.73a90896282f@nixpkgs.nixlore.dev>
In-Reply-To: <499491@nixpkgs.nixlore.dev>
References: <499491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499491/commits/73a90896282f1d2f54df6c6f927b61158035d7ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iq/iqtree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/iq/iqtree/package.nix b/pkgs/by-name/iq/iqtree/package.nix
index 9caab953b28b..2074fe2e0550 100644
--- a/pkgs/by-name/iq/iqtree/package.nix
+++ b/pkgs/by-name/iq/iqtree/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iqtree";
-  version = "3.0.1";
+  version = "3.1.3";
 
   src = fetchFromGitHub {
     owner = "iqtree";
     repo = "iqtree3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Zy/u7YSCoqkLwq6xOoFMFDInGYREea1gS+PzSP4F8Q=";
+    hash = "sha256-fWTqgx0TL1uSrO2Iix1wLgz4ft7+qELBXw+l9Rf2M3M=";
     fetchSubmodules = true;
   };
 
