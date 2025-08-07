From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] peazip: removed cross platform wording from meta attrs
Date: Thu, 07 Aug 2025 12:05:33 +0000
Message-ID: <431728.patch.ace3068d5c31@nixpkgs.nixlore.dev>
In-Reply-To: <431728@nixpkgs.nixlore.dev>
References: <431728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431728/commits/ace3068d5c31acbc7b3b9256beb55248c543bbfe
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixpkgs, peazip is not cross-platform but if it was, it could be read
from meta.platforms anyway.
---
 pkgs/by-name/pe/peazip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 003ddcc876a3..6525e6d90264 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -101,10 +101,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-    description = "Cross-platform file and archive manager";
   meta = {
+    description = "File and archive manager";
     longDescription = ''
-      Free Zip / Unzip software and Rar file extractor. Cross-platform file and archive manager.
+      Free Zip / Unzip software and Rar file extractor. File and archive manager.
 
       Features volume spanning, compression, authenticated encryption.
 
