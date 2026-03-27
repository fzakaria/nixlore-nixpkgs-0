From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pwru: 1.0.9 -> 1.0.11
Date: Fri, 27 Mar 2026 19:28:34 +0000
Message-ID: <504211.patch.dc0dc5585c56@nixpkgs.nixlore.dev>
In-Reply-To: <504211@nixpkgs.nixlore.dev>
References: <504211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504211/commits/dc0dc5585c56a52163d9e17766adefd42d266c1e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwru/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pw/pwru/package.nix b/pkgs/by-name/pw/pwru/package.nix
index cf94ef8cb974..d246f0ebcf18 100644
--- a/pkgs/by-name/pw/pwru/package.nix
+++ b/pkgs/by-name/pw/pwru/package.nix
@@ -8,16 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "pwru";
-  version = "1.0.9";
+  version = "1.0.11";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "pwru";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-3lIKbzwPX6okJT9CeErX5/innUK3VqnnbWPpvlSN+6U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P4CKQOSpRujrgBVVNj1DD1jHoN7DEZ18PrfSOKSd31Y=";
   };
 
   vendorHash = null;
+  
+  subPackages = [ "." ];
 
   nativeBuildInputs = [ clang ];
 
