From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk-sync: 0.3.1 -> 0.6.1
Date: Wed, 18 Nov 2026 05:47:23 +0000
Message-ID: <589762.patch.a0f030826d35@nixpkgs.nixlore.dev>
In-Reply-To: <589762@nixpkgs.nixlore.dev>
References: <589762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589762/commits/a0f030826d350a35f3bc56d506b66f402c72b824
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worktrunk-sync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk-sync/package.nix b/pkgs/by-name/wo/worktrunk-sync/package.nix
index e5050b511da9..8904abffd3ae 100644
--- a/pkgs/by-name/wo/worktrunk-sync/package.nix
+++ b/pkgs/by-name/wo/worktrunk-sync/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk-sync";
-  version = "0.3.1";
+  version = "0.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pablospe";
     repo = "worktrunk-sync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WrSFpUHLjl6rJa3f0cNxlGC/Im0NZD1/uxeuiZrrqMs=";
+    hash = "sha256-9EOC0nwohFdPQLjCMVl/Aq7yGo7FMJJFtxJLq7jcJxw=";
   };
 
-  cargoHash = "sha256-oYmZl1upgFeUKSHSBX0j+bYQ1cSZGtmGFc/k6a5ruVE=";
+  cargoHash = "sha256-9v+96wIsldpvr/KRvRy2dTPIiQVvuXsXNhvOIsy//eE=";
 
   nativeBuildInputs = [ makeWrapper ];
 
