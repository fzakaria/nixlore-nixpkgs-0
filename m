From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.11.11.02 -> 26.11.14.04
Date: Tue, 24 Nov 2026 14:49:03 +0000
Message-ID: <592608.patch.05998a125143@nixpkgs.nixlore.dev>
In-Reply-To: <592608@nixpkgs.nixlore.dev>
References: <592608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592608/commits/05998a1251435858300249a736492122b24b9be0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index c8f84ab275fd..1a33dc54c3c8 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.11.11.02";
-  buildId = "5990"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "c25d87beba012d30f590a9146bc45cd1dd25bf66";
+  version = "26.11.14.04";
+  buildId = "6004"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "da6c1e3cfbbe7d804343e46a5a8b831dc0deba2f";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -37,7 +37,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-WqXzXCSeQAZePLAmt9A08x/Rjk1h/IGfpAY0IMJJxfQ=";
+    hash = "sha256-8exHMbz/Py3q2sOVc7JySosrUukQgZKzwXFVS1HfVn8=";
   };
 
   nativeBuildInputs = [
