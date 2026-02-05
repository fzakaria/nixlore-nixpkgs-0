From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] updatecli: 0.125.0 -> 0.126.0
Date: Thu, 05 Feb 2026 16:51:43 +0000
Message-ID: <487343.patch.b223fe699108@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/b223fe6991087cc8bc4cc4c22caace429391d142
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/updatecli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
index 394d141b0482..855293cb32a8 100644
--- a/pkgs/by-name/up/updatecli/package.nix
+++ b/pkgs/by-name/up/updatecli/package.nix
@@ -12,17 +12,17 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "updatecli";
-  version = "0.125.0";
+  version = "0.126.0";
 
   src = fetchFromGitHub {
     owner = "updatecli";
     repo = "updatecli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ijtTHFfoIspdqO7gIVM4dAZd9vZO3yA9VYF7hUE7Eko=";
+    hash = "sha256-U+ud63358XF0tPI4mJE6MknFrJzDK9M7DPmgySrkkOM=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ZQjJRUjmxFfwdpqqcEGhv8G/YLLHvK+zvSrsh3AYOHc=";
+  vendorHash = "sha256-h5CIJXYhHOKJRzKIR1oE8m9m9C8NevkQDxjnZJ5nHaI=";
 
   # tests require network access
   doCheck = false;
