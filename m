From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updatecli: 0.123.0 -> 0.125.0
Date: Sat, 28 Nov 2026 15:30:06 +0000
Message-ID: <594607.patch.ada2066b0ab3@nixpkgs.nixlore.dev>
In-Reply-To: <594607@nixpkgs.nixlore.dev>
References: <594607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594607/commits/ada2066b0ab36de45f0d6b090c9b97a5b6e6391a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/updatecli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
index d329f430f8fe..164e75bbe3fc 100644
--- a/pkgs/by-name/up/updatecli/package.nix
+++ b/pkgs/by-name/up/updatecli/package.nix
@@ -12,17 +12,17 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "updatecli";
-  version = "0.123.0";
+  version = "0.125.0";
 
   src = fetchFromGitHub {
     owner = "updatecli";
     repo = "updatecli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/raZSiPU9AYP9yDgA5Bt4Fc/XJwv3tp/XC4LgCSxFfo=";
+    hash = "sha256-ijtTHFfoIspdqO7gIVM4dAZd9vZO3yA9VYF7hUE7Eko=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-NdSccZWDyULv3WCwRxWypYK9pLjtSL9EuSkGFnyJaB0=";
+  vendorHash = "sha256-ZQjJRUjmxFfwdpqqcEGhv8G/YLLHvK+zvSrsh3AYOHc=";
 
   # tests require network access
   doCheck = false;
