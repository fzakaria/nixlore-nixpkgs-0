From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.rocqnavi: 0.6.0 -> 1.0.0
Date: Wed, 02 Dec 2026 14:33:23 +0000
Message-ID: <596636.patch.d0cc7f0d8e15@nixpkgs.nixlore.dev>
In-Reply-To: <596636@nixpkgs.nixlore.dev>
References: <596636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596636/commits/d0cc7f0d8e15010aa74d346f261d0aa50583629f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/rocqnavi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocq-modules/rocqnavi/default.nix b/pkgs/development/rocq-modules/rocqnavi/default.nix
index 63073373031f..81438108d335 100644
--- a/pkgs/development/rocq-modules/rocqnavi/default.nix
+++ b/pkgs/development/rocq-modules/rocqnavi/default.nix
@@ -7,7 +7,7 @@
 
 with lib;
 let
-  minVersion = "0.6.0";
+  minVersion = "1.0.0";
   isNumericVersion = v: v != null && (builtins.match "[0-9]+\\.[0-9]+(\\.[0-9]+)?" v) != null;
   isUnsupportedOldVersion = isNumericVersion version && versions.isLt minVersion version;
 in
@@ -30,10 +30,10 @@ else
       in
       with versions;
       switch rocq-core.rocq-version [
-        (case (range "9.0" "9.3") "0.6.0")
+        (case (range "9.0" "9.3") "1.0.0")
       ] null;
     release = {
-      "0.6.0".hash = "sha256-Ahu54GDrY9NclLCv667S+fNC9xD0ZiZF0CmKgg7kziM=";
+      "1.0.0".hash = "sha256-0BK75VTxtpCuGA988eJf5mNSFEF5Baoyfo6vOXMXpmk=";
     };
     releaseRev = v: "rocqnavi." + v;
 
