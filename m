From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minijinja: 3.0.5 -> 3.1.0
Date: Fri, 13 Nov 2026 08:38:26 +0000
Message-ID: <587558.patch.a8e9b9180f40@nixpkgs.nixlore.dev>
In-Reply-To: <587558@nixpkgs.nixlore.dev>
References: <587558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587558/commits/a8e9b9180f40818b7cb462cf3d4bd38998ab13c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minijinja/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minijinja/package.nix b/pkgs/by-name/mi/minijinja/package.nix
index 5c947e274fbb..01ee168f0164 100644
--- a/pkgs/by-name/mi/minijinja/package.nix
+++ b/pkgs/by-name/mi/minijinja/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "minijinja";
-  version = "3.0.5";
+  version = "3.1.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mitsuhiko";
     repo = "minijinja";
     rev = finalAttrs.version;
-    hash = "sha256-8mvM9bNZfRU280UX/kLaXkzbMgv3P7gYRmfb1MixpOQ=";
+    hash = "sha256-D/CiEoGJE1+wjLv53xMTNJSALpBW6siK27jVQoi3oEE=";
   };
 
-  cargoHash = "sha256-CWWvvOyY1MBEiuWclO9H8HjQi7OVUXb9PuUJY70xG90=";
+  cargoHash = "sha256-KYkGDyOQ7QLT9/nt9s4Y6S5kuTvpTA8Cu8qi57fi+dI=";
 
   # The tests relies on the presence of network connection
   doCheck = false;
