From: "dave" <git@d.monke.fail>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu: 2606 -> 2606a
Date: Mon, 31 Aug 2026 19:26:10 +0000
Message-ID: <558511.patch.37d455a42de8@nixpkgs.nixlore.dev>
In-Reply-To: <558511@nixpkgs.nixlore.dev>
References: <558511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558511/commits/37d455a42de8d1e5ff6f5cd409bfedeff4466f83
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://dolphin-emu.org/blog/2026/06/25/dolphin-progress-report-release-2606/#:~:text=Hotfix%20Release%202606a,binary%20build%20script.

Security hotfix: GCZ/DOL/ELF/LZO/DSP-HLE/IOS vulns(GHSA-7pvc-j9pm-c2rp,
GHSA-27c8-xjgc-74mj, GHSA-4q28-hhjv-hf3f, GHSA-983q-fjjx-96h3,
GHSA-5fqv-9qrg-gm4j)
---
 pkgs/by-name/do/dolphin-emu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index a1a4802de7b0..2ae9bb0425ff 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -55,13 +55,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolphin-emu";
-  version = "2606";
+  version = "2606a";
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
     tag = finalAttrs.version;
-    hash = "sha256-Rs/b5Vnm1VAYpvC6YWj3bZqHBCw2SCHnzLro1UrvsdY=";
+    hash = "sha256-TAIxBEGbbYvoOi+dukr2Hij0J/NL9Iy6pcgf2bhEgI8=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
