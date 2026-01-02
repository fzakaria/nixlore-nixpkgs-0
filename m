From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kirc: 1.0.7 -> 1.2.2
Date: Fri, 02 Jan 2026 04:09:39 +0000
Message-ID: <476114.patch.1eab56cfea3c@nixpkgs.nixlore.dev>
In-Reply-To: <476114@nixpkgs.nixlore.dev>
References: <476114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476114/commits/1eab56cfea3c89e3d81f23cca09b18775de3c28c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kirc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kirc/package.nix b/pkgs/by-name/ki/kirc/package.nix
index b5830bc07871..802b2c9f071e 100644
--- a/pkgs/by-name/ki/kirc/package.nix
+++ b/pkgs/by-name/ki/kirc/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kirc";
-  version = "1.0.7";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "mcpcpc";
     repo = "kirc";
-    rev = finalAttrs.version;
-    hash = "sha256-ModcUryLJTbf19ZKZDQ05Wqqac5vBsCN7SaT0/TD4Ro=";
+    tag = finalAttrs.version;
+    hash = "sha256-0A2Es8/EAOMgxRNxT0P53E5QYeuYHv/p93UUeQxM5gc=";
   };
 
   dontConfigure = true;
