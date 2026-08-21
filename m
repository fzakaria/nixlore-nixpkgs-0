From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clpeak: 2.0.13 -> 3.0.4
Date: Fri, 21 Aug 2026 08:26:23 +0000
Message-ID: <554978.patch.990a89df7fdd@nixpkgs.nixlore.dev>
In-Reply-To: <554978@nixpkgs.nixlore.dev>
References: <554978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554978/commits/990a89df7fdde547eec5e18420baaed8949d1af5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clpeak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clpeak/package.nix b/pkgs/by-name/cl/clpeak/package.nix
index 048f1739585d..4dd02cbc35c0 100644
--- a/pkgs/by-name/cl/clpeak/package.nix
+++ b/pkgs/by-name/cl/clpeak/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clpeak";
-  version = "2.0.13";
+  version = "3.0.4";
 
   src = fetchFromGitHub {
     owner = "krrishnarraj";
     repo = "clpeak";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-tybt85jxoaWLUuZNFAla+2t0rLSanapc9w3lgez9uPI=";
+    hash = "sha256-gBGpf4MBhIPeDnVOAOgwQic9MYVQTN40Pdo4bdLbZQQ=";
   };
 
   nativeBuildInputs = [ cmake ];
