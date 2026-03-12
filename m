From: "System administrator" <root@jonquille.jonquille>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] jmc2obj: use tag instead of rev
Date: Thu, 12 Mar 2026 15:59:53 +0000
Message-ID: <499297.patch.be3273088cff@nixpkgs.nixlore.dev>
In-Reply-To: <499297@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297/commits/be3273088cffe3b04fc03334120c0db955fa2c88
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jm/jmc2obj/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
index 10e2d0612758..efc0114dc310 100644
--- a/pkgs/by-name/jm/jmc2obj/package.nix
+++ b/pkgs/by-name/jm/jmc2obj/package.nix
@@ -14,7 +14,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "jmc2obj";
     repo = "j-mc-2-obj";
-    rev = version;
+    tag = version;
     hash = "sha256-3+vH1pGJ6I4oobb2vk+J5GrOQrSLNoCuBIC9OsWYCj0=";
   };
 
