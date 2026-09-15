From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo-workflows: 4.1.6 -> 4.1.7
Date: Tue, 15 Sep 2026 19:53:22 +0000
Message-ID: <563679.patch.712f20ecae83@nixpkgs.nixlore.dev>
In-Reply-To: <563679@nixpkgs.nixlore.dev>
References: <563679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563679/commits/712f20ecae83762aefd45c307843c45b7e350888
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argo-workflows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index 5ee7f1213e3d..b8c165b8f475 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "argo-workflows";
-  version = "4.1.6";
+  version = "4.1.7";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-workflows";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HBWtjVJ3aPvus1luNRProRz7lWcDNg0nOsRH31COAJE=";
+    hash = "sha256-iI6S5pllHEKahHsd9NJpGhIitXP1Xa7KTu5iQk+ouF4=";
   };
 
-  vendorHash = "sha256-omXobtLJIQWolpt8KwkBg3F0jqP2ntLOht6MaTdgC3Y=";
+  vendorHash = "sha256-IsgQLQozYyEJyU53q5jvABDoJA7AFt5D4lh7nQgzG98=";
 
   doCheck = false;
 
