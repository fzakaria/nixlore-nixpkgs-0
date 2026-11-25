From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clockenstein: 2.0.3 -> 2.0.5
Date: Wed, 25 Nov 2026 02:06:27 +0000
Message-ID: <592783.patch.03efd2df24f2@nixpkgs.nixlore.dev>
In-Reply-To: <592783@nixpkgs.nixlore.dev>
References: <592783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592783/commits/03efd2df24f2fdf7800f8c84e687e17e219b423f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clockenstein/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clockenstein/package.nix b/pkgs/by-name/cl/clockenstein/package.nix
index 1c9d01da4066..2658b8e8ee02 100644
--- a/pkgs/by-name/cl/clockenstein/package.nix
+++ b/pkgs/by-name/cl/clockenstein/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clockenstein";
-  version = "2.0.3";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "clockenstein";
     tag = finalAttrs.version;
-    hash = "sha256-kR1E6U2PyEEs2MHw4pyo/pJm5QQb6nreeL7qsWadGEw=";
+    hash = "sha256-QfS50YarufrmfnJlqKKMh/AGE56eHo8yB3O+CxiLOQg=";
   };
 
   strictDeps = true;
