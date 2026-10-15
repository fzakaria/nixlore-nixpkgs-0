From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shadps4: 0.19.0 -> 0.20.0
Date: Thu, 15 Oct 2026 03:45:05 +0000
Message-ID: <574235.patch.271ef66076d2@nixpkgs.nixlore.dev>
In-Reply-To: <574235@nixpkgs.nixlore.dev>
References: <574235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574235/commits/271ef66076d2505a5554712b483f481ee4fbc380
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.20.0
Diff: https://github.com/shadps4-emu/shadPS4/compare/v.0.19.0...v.0.20.0
---
 pkgs/by-name/sh/shadps4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index c0e08547aea2..28756f86de11 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -63,13 +63,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-idlvgqiM+aBtAKRqcmQ1TnhnU2EPJYO9CPvAnKc6pMM=";
+    hash = "sha256-xf8m8mVP1YyfocLLsH4YhBzVpkOQQQTtq2SDkyuI5EU=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
