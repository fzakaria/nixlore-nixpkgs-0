From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spire-tpm-plugin: 1.11.1 -> 1.11.3
Date: Mon, 11 May 2026 13:08:03 +0000
Message-ID: <519028.patch.bf9a705ae2c7@nixpkgs.nixlore.dev>
In-Reply-To: <519028@nixpkgs.nixlore.dev>
References: <519028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519028/commits/bf9a705ae2c74e67a0a9cbd2963821e3b822ced5
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spire-tpm-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spire-tpm-plugin/package.nix b/pkgs/by-name/sp/spire-tpm-plugin/package.nix
index 299bae4d1d00..90a95f0e5ba7 100644
--- a/pkgs/by-name/sp/spire-tpm-plugin/package.nix
+++ b/pkgs/by-name/sp/spire-tpm-plugin/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "spire-tpm-plugin";
-  version = "1.11.1";
+  version = "1.11.3";
 
   src = fetchFromGitHub {
     owner = "spiffe";
     repo = "spire-tpm-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6hy1aQg0tS2wxOZRbZLv82HQEufVmW/a5L6Da+bNeHU=";
+    hash = "sha256-QHFLFotfMyUxKQHN1CcmNMvLvMEatltZPHiUA3G5QWo=";
   };
 
   proxyVendor = true;
