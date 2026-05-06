From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipper2: 2.0.1 -> 2.0.1_DLLs
Date: Wed, 06 May 2026 13:02:40 +0000
Message-ID: <517304.patch.43dad5fe8c49@nixpkgs.nixlore.dev>
In-Reply-To: <517304@nixpkgs.nixlore.dev>
References: <517304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517304/commits/43dad5fe8c491974ea979252ae52357d3567b613
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipper2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clipper2/package.nix b/pkgs/by-name/cl/clipper2/package.nix
index 7bd1361a4f9a..b4e967e1f346 100644
--- a/pkgs/by-name/cl/clipper2/package.nix
+++ b/pkgs/by-name/cl/clipper2/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clipper2";
-  version = "2.0.1";
+  version = "2.0.1_DLLs";
 
   src = fetchFromGitHub {
     owner = "AngusJohnson";
