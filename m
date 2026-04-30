From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/53] adreaper: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:12 +0000
Message-ID: <514908.patch.89d1a74ba4be@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/89d1a74ba4be44aefd3302e64cc4c18dd503100c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adreaper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adreaper/package.nix b/pkgs/by-name/ad/adreaper/package.nix
index 796de3c530e4..806fd1a78eda 100644
--- a/pkgs/by-name/ad/adreaper/package.nix
+++ b/pkgs/by-name/ad/adreaper/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
   version = "1.1";
 
   src = fetchFromGitHub {
-    owner = "AidenPearce369";
+    owner = "m0n1x90";
     repo = "ADReaper";
     rev = "ADReaperv${finalAttrs.version}";
     sha256 = "sha256-+FCb5TV9MUcRyex2M4rn2RhcIsXQFbtm1T4r7MpcRQs=";
@@ -24,8 +24,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Enumeration tool for Windows Active Directories";
-    homepage = "https://github.com/AidenPearce369/ADReaper";
-    changelog = "https://github.com/AidenPearce369/ADReaper/releases/tag/ADReaperv${finalAttrs.version}";
+    homepage = "https://github.com/m0n1x90/ADReaper";
+    changelog = "https://github.com/m0n1x90/ADReaper/releases/tag/ADReaperv${finalAttrs.version}";
     # Upstream doesn't have a license yet
     # https://github.com/AidenPearce369/ADReaper/issues/2
     license = with lib.licenses; [ unfree ];
