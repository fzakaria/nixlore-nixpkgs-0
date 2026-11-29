From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcx: 1.8.0 -> 1.9.1
Date: Sun, 29 Nov 2026 08:26:00 +0000
Message-ID: <594941.patch.11e7f30ffedf@nixpkgs.nixlore.dev>
In-Reply-To: <594941@nixpkgs.nixlore.dev>
References: <594941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594941/commits/11e7f30ffedf97fee2afd5fe77655fc5faa68200
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
index 648740613909..a02a32e4f27d 100644
--- a/pkgs/by-name/gc/gcx/package.nix
+++ b/pkgs/by-name/gc/gcx/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gcx";
-  version = "1.8.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "gcx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D2CfVp9RyecupO3GbPHEJ8+hJglGdrypWwHJsWfM+W8=";
+    hash = "sha256-ehNAONaop/2Pde2C+pxx276rY0KavgrfPPRKp/RrzmU=";
   };
 
-  vendorHash = "sha256-dinvIeRZDlA6tIWcxPBBWaOdjw2sLuTEpQaIUJjqXUo=";
+  vendorHash = "sha256-heXBPlfpB6oDlrIe9O4TDrIad+N8iM4oQ7/tWWNGEKw=";
 
   subPackages = [ "cmd/gcx" ];
 
