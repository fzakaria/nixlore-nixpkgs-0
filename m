From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugs: 2.1.27 -> 2.1.30
Date: Fri, 13 Nov 2026 12:34:28 +0000
Message-ID: <587653.patch.d75d8771b367@nixpkgs.nixlore.dev>
In-Reply-To: <587653@nixpkgs.nixlore.dev>
References: <587653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587653/commits/d75d8771b367056196847bf17c3d028c5dd40da4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ug/ugs/package.nix b/pkgs/by-name/ug/ugs/package.nix
index 74e971bc3953..6d89ccfb77cb 100644
--- a/pkgs/by-name/ug/ugs/package.nix
+++ b/pkgs/by-name/ug/ugs/package.nix
@@ -19,11 +19,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ugs";
-  version = "2.1.27";
+  version = "2.1.30";
 
   src = fetchzip {
     url = "https://github.com/winder/Universal-G-Code-Sender/releases/download/v${finalAttrs.version}/UniversalGcodeSender.zip";
-    hash = "sha256-uIQQ+KtsrTGzmJAbNtuyRah/Oo7+lO9pHh6zIn98hcA=";
+    hash = "sha256-8PHFuXnRxP/l9eAUR6GKqDo/GZGKRQoE+TFHFIWMiM8=";
   };
 
   dontUnpack = true;
