From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/36] rPackages.ready4: fix build
Date: Fri, 13 Feb 2026 06:13:05 +0000
Message-ID: <490019.patch.8df41d9da3d9@nixpkgs.nixlore.dev>
In-Reply-To: <490019@nixpkgs.nixlore.dev>
References: <490019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490019/commits/8df41d9da3d984f9b0535c408f72232f4d92a052
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index def9c10c335e..670e1f2de27a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1706,6 +1706,7 @@ let
     "PCRA"
     "PSCBS"
     "iemisc"
+    "ready4"
     "red"
     "repmis"
     "R_cache"
