From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.10.30.01 -> 26.11.11.02
Date: Thu, 12 Nov 2026 04:38:55 +0000
Message-ID: <587020.patch.91adfe9a1996@nixpkgs.nixlore.dev>
In-Reply-To: <587020@nixpkgs.nixlore.dev>
References: <587020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587020/commits/91adfe9a1996ba595b7331f1b4503c04fdcfdd68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 12e955baaae9..c8f84ab275fd 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.10.30.01";
-  buildId = "5959"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "60494698e7d0955b3bf747f91e4cd07a09135de3";
+  version = "26.11.11.02";
+  buildId = "5990"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "c25d87beba012d30f590a9146bc45cd1dd25bf66";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -37,7 +37,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-JU5d5x/Hp2zLh0rzRdeEx1MP5X+aXFnpGKf54NLCE58=";
+    hash = "sha256-WqXzXCSeQAZePLAmt9A08x/Rjk1h/IGfpAY0IMJJxfQ=";
   };
 
   nativeBuildInputs = [
