From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnfc-nci: 2.4.1-unstable-2024-08-05 -> 2.4.1-unstable-2026-08-11
Date: Tue, 11 Aug 2026 13:20:29 +0000
Message-ID: <551490.patch.4da4ac3a0ba1@nixpkgs.nixlore.dev>
In-Reply-To: <551490@nixpkgs.nixlore.dev>
References: <551490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551490/commits/4da4ac3a0ba13b009664c42778a9473e219651b8
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnfc-nci/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libnfc-nci/package.nix b/pkgs/by-name/li/libnfc-nci/package.nix
index 6e83a6ebf777..a3038946c7d2 100644
--- a/pkgs/by-name/li/libnfc-nci/package.nix
+++ b/pkgs/by-name/li/libnfc-nci/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnfc-nci";
-  version = "2.4.1-unstable-2024-08-05";
+  version = "2.4.1-unstable-2026-08-11";
 
   src = fetchFromGitHub {
     owner = "StarGate01";
     repo = "linux_libnfc-nci";
-    rev = "7ce9c8aad0e37850a49b6d8dcc22ae5c783268e7";
-    sha256 = "sha256-iSvDiae+A2hUok426Lj5TMn3Q9G+vH1G0jajP48PehQ=";
+    rev = "1ed3cced60d3c7c5bb08486d54db322ac099a3dd";
+    sha256 = "sha256-eIYey7N3CWomEDYQ8OVdx/f6vZN+TavYhNMiYh5KJPo=";
   };
 
   nativeBuildInputs = [ pkg-config ];
