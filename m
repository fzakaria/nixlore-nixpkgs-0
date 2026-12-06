From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_054/100]_reproxy:_1.7.5_=E2=86=92_1.7.6?=
Date: Sun, 06 Dec 2026 17:29:03 +0000
Message-ID: <598381.patch.b0572fc794e6@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/b0572fc794e6655cc9552c321c32446c98dd6773
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
index 46dd04618e4a..269b743b8441 100644
--- a/pkgs/by-name/re/reproxy/package.nix
+++ b/pkgs/by-name/re/reproxy/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "reproxy";
-  version = "1.7.5";
+  version = "1.7.6";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "umputun";
     repo = "reproxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g8oV8taxmnL9Pkx9Pq6+aJA2z22CDNa7rRdpbWOvU1c=";
+    hash = "sha256-EjbwaGn7Llqqc6vPZKZ3qoMwwRUbNFuEM3AsXwXadSY=";
   };
 
   vendorHash = null;
