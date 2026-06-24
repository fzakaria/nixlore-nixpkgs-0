From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-wifisync: 0.2.3 -> 0.2.4
Date: Wed, 24 Jun 2026 16:13:08 +0000
Message-ID: <534994.patch.d0c1f97a42e8@nixpkgs.nixlore.dev>
In-Reply-To: <534994@nixpkgs.nixlore.dev>
References: <534994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534994/commits/d0c1f97a42e8d7fb99075a9aa230771e15e397ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asahi-wifisync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asahi-wifisync/package.nix b/pkgs/by-name/as/asahi-wifisync/package.nix
index 23304483d168..00adea5d97ee 100644
--- a/pkgs/by-name/as/asahi-wifisync/package.nix
+++ b/pkgs/by-name/as/asahi-wifisync/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asahi-wifisync";
-  version = "0.2.3";
+  version = "0.2.4";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-YO7Yq3S7F7WuW79MR1wrViw3tTBZi8XIsXrd4f0xCzs=";
+    hash = "sha256-ifLXeT9J4J+ghli9QKX0PKrdQbNs/TwDFnKV5iurtgQ=";
   };
 
-  cargoHash = "sha256-cfgsY34wFeBTy0CYwVRZN22Ndifn6ZPs2t6f8DS3S2k=";
+  cargoHash = "sha256-XSNpKRPtgoM3oDnCdnhVMzec0r7NzTg4ag+JKANoaWw=";
   cargoDepsName = finalAttrs.pname;
 
   passthru = {
