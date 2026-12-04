From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit: 372 -> 373
Date: Fri, 04 Dec 2026 00:10:17 +0000
Message-ID: <597269.patch.2640a036ed48@nixpkgs.nixlore.dev>
In-Reply-To: <597269@nixpkgs.nixlore.dev>
References: <597269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597269/commits/2640a036ed4846bc12543870a94a016baa2ff063
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index 2682c6eea06d..0cff399e16fa 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -47,13 +47,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit";
-  version = "372";
+  version = "373";
 
   src = fetchFromGitHub {
     owner = "cockpit-project";
     repo = "cockpit";
     tag = finalAttrs.version;
-    hash = "sha256-ZK1bT61kkHT0FScbqsXMU7PJmYPOYMxtaAREyJCIgSA=";
+    hash = "sha256-yaUJ9fYbVQnVY0OxtfvvaY65XaS9jZzkWMbC6Vzq8Ns=";
     fetchSubmodules = true;
   };
 
