From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tun2proxy: 0.8.4 -> 0.8.5
Date: Fri, 16 Oct 2026 07:08:49 +0000
Message-ID: <574737.patch.d9ee39ff54bd@nixpkgs.nixlore.dev>
In-Reply-To: <574737@nixpkgs.nixlore.dev>
References: <574737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574737/commits/d9ee39ff54bd802d501750273f8ac6610050512f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tun2proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
index df81e4310ef8..99daeb033347 100644
--- a/pkgs/by-name/tu/tun2proxy/package.nix
+++ b/pkgs/by-name/tu/tun2proxy/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tun2proxy";
-  version = "0.8.4";
+  version = "0.8.5";
 
   src = fetchCrate {
     pname = "tun2proxy";
     inherit (finalAttrs) version;
-    hash = "sha256-NlmVgE4gQm/CZa92/UBD+kOrKCnYNalsGpGIMx0hcQM=";
+    hash = "sha256-RUmDCLJkeJX/8k2HVAkZaom3xKRtYF8KY0I15jJHyEs=";
   };
 
-  cargoHash = "sha256-tbp67p3sqdg+qDmVTWIsPsd+igvLJnNb8WCyupFEikg=";
+  cargoHash = "sha256-nYEiTt7535H/OHbxhXrhAATopSHy5fS73+1mjmQd3bk=";
 
   env.GIT_HASH = "000000000000000000000000000000000000000000000000000";
 
