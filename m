From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] subsurface: 6.0.5231 -> 6.0.5414
Date: Thu, 31 Jul 2025 12:11:31 +0000
Message-ID: <429829.patch.562849de8b79@nixpkgs.nixlore.dev>
In-Reply-To: <429829@nixpkgs.nixlore.dev>
References: <429829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429829/commits/562849de8b7941a4b68ac4ee2a15068b69c4e478
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/subsurface/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index cbb9e9b1d3aa..c360654469a9 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -30,14 +30,14 @@
 }:
 
 let
-  version = "6.0.5231";
+  version = "6.0.5414";
 
   subsurfaceSrc = (
     fetchFromGitHub {
       owner = "Subsurface";
       repo = "subsurface";
-      rev = "38a0050ac33566dfd34bf94cf1d7ac66034e4118";
-      hash = "sha256-6fNcBF/Ep2xs2z83ZQ09XNb/ZkhK1nUNLChV1x8qh0Y=";
+      rev = "528bc9785d53a485bf38270687abfe239060a8af";
+      hash = "sha256-TtqT+H/kvyP7LXrDv/pwPxmZcTCsmzuqS3/IJmBAdRY=";
       fetchSubmodules = true;
     }
   );
