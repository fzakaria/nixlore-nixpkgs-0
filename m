From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clockenstein: 2.0.5 -> 2.0.6
Date: Fri, 04 Dec 2026 21:01:03 +0000
Message-ID: <597652.patch.542eedaf369e@nixpkgs.nixlore.dev>
In-Reply-To: <597652@nixpkgs.nixlore.dev>
References: <597652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597652/commits/542eedaf369ea581fa7d773f61987a5d9f37b17a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clockenstein/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clockenstein/package.nix b/pkgs/by-name/cl/clockenstein/package.nix
index 2658b8e8ee02..13d416e12770 100644
--- a/pkgs/by-name/cl/clockenstein/package.nix
+++ b/pkgs/by-name/cl/clockenstein/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clockenstein";
-  version = "2.0.5";
+  version = "2.0.6";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "clockenstein";
     tag = finalAttrs.version;
-    hash = "sha256-QfS50YarufrmfnJlqKKMh/AGE56eHo8yB3O+CxiLOQg=";
+    hash = "sha256-0GVIWLWZvE5w/HMAdYpkt0/lcUig61DwffvbySvvOgQ=";
   };
 
   strictDeps = true;
