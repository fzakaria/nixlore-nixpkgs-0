From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] avisynthplus: drop `libdevil` dependency
Date: Tue, 16 Sep 2025 16:03:06 +0000
Message-ID: <443479.patch.b4a04a92a102@nixpkgs.nixlore.dev>
In-Reply-To: <443479@nixpkgs.nixlore.dev>
References: <443479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443479/commits/b4a04a92a10285cd63b5326d8b53bc461cbedecf
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optional dependency, used only for the `ImageSeq` plugin.
---
 pkgs/by-name/av/avisynthplus/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/av/avisynthplus/package.nix b/pkgs/by-name/av/avisynthplus/package.nix
index c224ec6a02db..7de69303bc88 100644
--- a/pkgs/by-name/av/avisynthplus/package.nix
+++ b/pkgs/by-name/av/avisynthplus/package.nix
@@ -6,7 +6,6 @@
   cmake,
   pkg-config,
   gitUpdater,
-  libdevil,
   soundtouch,
 }:
 
@@ -27,7 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    libdevil
     soundtouch
   ];
 
