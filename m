From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openmm: 8.5.2 -> 8.6.0
Date: Thu, 20 Aug 2026 00:47:25 +0000
Message-ID: <554543.patch.1009e054264c@nixpkgs.nixlore.dev>
In-Reply-To: <554543@nixpkgs.nixlore.dev>
References: <554543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554543/commits/1009e054264c18ff5b1a2b04030e570745943c0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmm/package.nix b/pkgs/by-name/op/openmm/package.nix
index 381622a5f842..9d21cb32326c 100644
--- a/pkgs/by-name/op/openmm/package.nix
+++ b/pkgs/by-name/op/openmm/package.nix
@@ -27,7 +27,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "openmm";
-  version = "8.5.2";
+  version = "8.6.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -36,7 +36,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "openmm";
     repo = "openmm";
     tag = finalAttrs.version;
-    hash = "sha256-9mOgnMgRU7zE9UWJ03VNoOTt76nPTHXZ4xkSKtOTwng=";
+    hash = "sha256-G4OPiQ5GWM0Uu/fRK8TZoS/12fLkjtRSSXxKYSSJ3M8=";
   };
 
   # "This test is stochastic and may occasionally fail". It does.
