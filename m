From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] intel-oneapi.{base,hpc}.updateScript: remove unused jq import
Date: Fri, 20 Mar 2026 22:07:10 +0000
Message-ID: <501780.patch.dfc350657299@nixpkgs.nixlore.dev>
In-Reply-To: <501780@nixpkgs.nixlore.dev>
References: <501780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501780/commits/dfc3506572999cf65fc579c18d7d09d335bed5e4
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-oneapi/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
index 78651e36526d..211ad48f8259 100644
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -16,7 +16,6 @@
   # For the updater script
   writeShellApplication,
   curl,
-  jq,
   htmlq,
   common-updater-scripts,
   writableTmpDirAsHomeHook,
@@ -133,7 +132,6 @@
       name = "update-intel-oneapi";
       runtimeInputs = [
         curl
-        jq
         htmlq
         common-updater-scripts
       ];
