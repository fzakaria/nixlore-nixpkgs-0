From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privatebin: 2.0.6 -> 2.1.0
Date: Sun, 18 Oct 2026 19:55:51 +0000
Message-ID: <575732.patch.5e49d012027f@nixpkgs.nixlore.dev>
In-Reply-To: <575732@nixpkgs.nixlore.dev>
References: <575732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575732/commits/5e49d012027f381938c2660e2271241cf38061f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a30f5fa61ceeab52ef2b4583461d257cb354abc)
---
 pkgs/by-name/pr/privatebin/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/privatebin/package.nix b/pkgs/by-name/pr/privatebin/package.nix
index e7d8bebe5cb4..e62a63adf52b 100644
--- a/pkgs/by-name/pr/privatebin/package.nix
+++ b/pkgs/by-name/pr/privatebin/package.nix
@@ -7,13 +7,15 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "privatebin";
-  version = "2.0.6";
+  version = "2.1.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "PrivateBin";
     repo = "PrivateBin";
     tag = finalAttrs.version;
-    hash = "sha256-RSgTbFUbpGUSL7rg/aWkkzDRHt/Iq9w5xDpjEsZLYa8=";
+    hash = "sha256-vh22kLRqgAXnTT2XqTnVcMQfEFBolcKd3ocSdrXnXPU=";
   };
 
   installPhase = ''
