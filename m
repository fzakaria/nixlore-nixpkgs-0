From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inshellisense: 0.0.4 -> 0.1.0
Date: Wed, 11 Nov 2026 02:22:50 +0000
Message-ID: <586524.patch.d3c1959c0685@nixpkgs.nixlore.dev>
In-Reply-To: <586524@nixpkgs.nixlore.dev>
References: <586524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586524/commits/d3c1959c06850573df4051de847b789c9d424627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inshellisense/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inshellisense/package.nix b/pkgs/by-name/in/inshellisense/package.nix
index f7e9e07c5e85..d7269fa23d06 100644
--- a/pkgs/by-name/in/inshellisense/package.nix
+++ b/pkgs/by-name/in/inshellisense/package.nix
@@ -7,20 +7,20 @@
 
 buildNpmPackage rec {
   pname = "inshellisense";
-  version = "0.0.4";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "inshellisense";
     tag = version;
-    hash = "sha256-5gVFP1AFFP4o9MNUqkRtgrTkKuMb37CU/c8TcrwZkRY=";
+    hash = "sha256-rHw3nsVb+KplZaWTt8gfbuMu0KgSdBp+oQcxAV3xihE=";
   };
 
   # Building against nodejs-24 is not yet supported by upstream.
   # https://github.com/microsoft/inshellisense/issues/369
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-JP9m624XxR6M18+jSWEh/E8WxIUjHnPN1eKW4iqUmSc=";
+  npmDepsHash = "sha256-Dr+DaND5+aZssHTc55Eo2Qg7O9k/3RUrUmfonFRpDZY=";
 
   meta = {
     description = "IDE style command line auto complete";
