From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] torque: make use of lib.licenses
Date: Sat, 04 Oct 2025 14:58:26 +0000
Message-ID: <448555.patch.0cbf4b21018d@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/0cbf4b21018d21c0f8682cdc34aa1a2b2a00c3f1
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torque/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/torque/package.nix b/pkgs/by-name/to/torque/package.nix
index 49210ab7179a..55162d324708 100644
--- a/pkgs/by-name/to/torque/package.nix
+++ b/pkgs/by-name/to/torque/package.nix
@@ -94,6 +94,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/adaptivecomputing/torque";
     description = "Resource management system for submitting and controlling jobs on supercomputers, clusters, and grids";
     platforms = platforms.linux;
-    license = "TORQUEv1.1";
+    license = lib.licenses.torque11;
   };
 }
