From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convimg: 9.4 -> 10.3
Date: Thu, 15 Jan 2026 17:40:23 +0000
Message-ID: <480432.patch.8692c46da78f@nixpkgs.nixlore.dev>
In-Reply-To: <480432@nixpkgs.nixlore.dev>
References: <480432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480432/commits/8692c46da78fcdaa733c9ec79e2587fa599fb4a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convimg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/convimg/package.nix b/pkgs/by-name/co/convimg/package.nix
index 56af50db6f8f..505ac4ff7dc7 100644
--- a/pkgs/by-name/co/convimg/package.nix
+++ b/pkgs/by-name/co/convimg/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "convimg";
-  version = "9.4";
+  version = "10.3";
 
   src = fetchFromGitHub {
     owner = "mateoconlechuga";
     repo = "convimg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5insJ391Usef8GF3Yh74PEqE534zitQg9udFRPcz69g=";
+    hash = "sha256-osLtxnugSYmIyepQzvQAOt06vTtTHd1ft9EOPuBUkXU=";
     fetchSubmodules = true;
   };
 
