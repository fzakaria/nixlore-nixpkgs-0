From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] moarvm: 2026.07 -> 2026.09
Date: Sat, 14 Nov 2026 12:49:58 +0000
Message-ID: <588154.patch.6b1ed42f0633@nixpkgs.nixlore.dev>
In-Reply-To: <588154@nixpkgs.nixlore.dev>
References: <588154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588154/commits/6b1ed42f06330bb077a568578c0bbfc9d6d0895f
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moarvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moarvm/package.nix b/pkgs/by-name/mo/moarvm/package.nix
index 5839dd9389a7..732bcb1099f4 100644
--- a/pkgs/by-name/mo/moarvm/package.nix
+++ b/pkgs/by-name/mo/moarvm/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "moarvm";
-  version = "2026.07";
+  version = "2026.09";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "MoarVM";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-zdmBlDtu5y54iwfXAcx79amfhee+Jw94sIAfdF6rfSk=";
+    hash = "sha256-GOtqY/A70sMvJQWUahgASpcn45RrLGxXu2ydJwgxo5E=";
   };
 
   nativeBuildInputs = [ pkg-config ];
