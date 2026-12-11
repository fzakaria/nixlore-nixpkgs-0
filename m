From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vg: 1.78.0 -> 1.79.0
Date: Fri, 11 Dec 2026 07:15:40 +0000
Message-ID: <600646.patch.8e75760e0bc9@nixpkgs.nixlore.dev>
In-Reply-To: <600646@nixpkgs.nixlore.dev>
References: <600646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600646/commits/8e75760e0bc9b83d880aa57c6cd7a1b8eed545c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vg/vg/package.nix b/pkgs/by-name/vg/vg/package.nix
index dc3d9a72f21b..e03f28ab92da 100644
--- a/pkgs/by-name/vg/vg/package.nix
+++ b/pkgs/by-name/vg/vg/package.nix
@@ -43,13 +43,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vg";
-  version = "1.78.0";
+  version = "1.79.0";
 
   src = fetchFromGitHub {
     owner = "vgteam";
     repo = "vg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jhpDUBcpid7ulX1ng9gyEj+IxnRiEZ+5IqS0wStxDU0=";
+    hash = "sha256-KhPQS+qtbaUAwepcKV1fth8JT3BItgVKQwofN/ElLUM=";
     fetchSubmodules = true;
   };
 
