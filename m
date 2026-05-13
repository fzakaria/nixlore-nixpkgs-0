From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] interlude: 0.7.28.1 -> 0.7.28.2
Date: Wed, 13 May 2026 12:18:29 +0000
Message-ID: <519772.patch.34e2bac90db2@nixpkgs.nixlore.dev>
In-Reply-To: <519772@nixpkgs.nixlore.dev>
References: <519772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519772/commits/34e2bac90db2fdc592460e4fa099d8caaf6a0b72
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interlude/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/interlude/package.nix b/pkgs/by-name/in/interlude/package.nix
index e2272f859556..e4ce5241e2b3 100644
--- a/pkgs/by-name/in/interlude/package.nix
+++ b/pkgs/by-name/in/interlude/package.nix
@@ -15,7 +15,7 @@
 }:
 
 let
-  version = "0.7.28.1";
+  version = "0.7.28.2";
 in
 buildDotnetModule {
   pname = "interlude";
@@ -26,7 +26,7 @@ buildDotnetModule {
     repo = "YAVSRG";
     tag = "interlude-v${version}";
     fetchSubmodules = true;
-    hash = "sha256-0Qbnywbq4cs/WPhvCou31FFKdqjRhZ4Aww06D1h5Nx4=";
+    hash = "sha256-39GhnQcp5yaHC2fGnXkjny7e7QphBYih+PUuj3GR6qA=";
   };
 
   patches = [
