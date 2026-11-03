From: "Sylvester Roos" <sylvester@sylvesterroos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kamal-proxy: 0.9.2 -> 0.10.2
Date: Tue, 03 Nov 2026 09:50:00 +0000
Message-ID: <582614.patch.bbeb15475b3d@nixpkgs.nixlore.dev>
In-Reply-To: <582614@nixpkgs.nixlore.dev>
References: <582614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582614/commits/bbeb15475b3d1969db60c4ad611dc9217a9c7624
X-GitHub-Login: sylvesterroos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamal-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
index 33321fdaeff0..512cd96ffabe 100644
--- a/pkgs/by-name/ka/kamal-proxy/package.nix
+++ b/pkgs/by-name/ka/kamal-proxy/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kamal-proxy";
-  version = "0.9.2";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "basecamp";
     repo = "kamal-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kB2mOw3/kkckiud00HeOQ4ItyKfAfeeK6xR1vuJZgjo=";
+    hash = "sha256-2hVmQnFZ5HftoPU8ELoi76QqnZwP+deIWWImcmcOGh8=";
   };
 
-  vendorHash = "sha256-Zw2a3mBmYNvIYXg7TdO6zi9PHPyGDdbKj6eOVvBWVQY=";
+  vendorHash = "sha256-82a2r5zKZu3Yh+9Vl9NroVxIP2T0KR7Vdn2GjuS3Uy0=";
 
   subPackages = [ "cmd/kamal-proxy" ];
 
