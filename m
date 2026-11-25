From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kamal-proxy: 0.10.2 -> 0.10.3
Date: Wed, 25 Nov 2026 05:54:17 +0000
Message-ID: <592839.patch.b17110bf9dae@nixpkgs.nixlore.dev>
In-Reply-To: <592839@nixpkgs.nixlore.dev>
References: <592839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592839/commits/b17110bf9dae929bd04b40f5af72bff06d527b22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamal-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
index 512cd96ffabe..fed8a69b1a4c 100644
--- a/pkgs/by-name/ka/kamal-proxy/package.nix
+++ b/pkgs/by-name/ka/kamal-proxy/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kamal-proxy";
-  version = "0.10.2";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "basecamp";
     repo = "kamal-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2hVmQnFZ5HftoPU8ELoi76QqnZwP+deIWWImcmcOGh8=";
+    hash = "sha256-cx4ruglwWWhzbb+rdEz3iUXK1F3mhregz/QY/4YjjT0=";
   };
 
-  vendorHash = "sha256-82a2r5zKZu3Yh+9Vl9NroVxIP2T0KR7Vdn2GjuS3Uy0=";
+  vendorHash = "sha256-LQjpn5fKADbYPIsRshzdMNViw4j43hOdWeerB3GRRkY=";
 
   subPackages = [ "cmd/kamal-proxy" ];
 
