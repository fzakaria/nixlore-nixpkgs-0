From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: 1.18-unstable-2025-11-03 -> 0-unstable-2025-12-09
Date: Wed, 10 Dec 2025 12:43:38 +0000
Message-ID: <469581.patch.82912a7855d3@nixpkgs.nixlore.dev>
In-Reply-To: <469581@nixpkgs.nixlore.dev>
References: <469581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469581/commits/82912a7855d3ca7700e58a109fd0707f490c7e80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index 007affbf0340..6dadb614b844 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "1.18-unstable-2025-11-03";
+  version = "0-unstable-2025-12-09";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "b56f4176cb9b0c0501da659ac54d4c5877862c7b";
-    hash = "sha256-fOYJak+DiGM3vazKwOffTGuqPuUi7p+I0phBmtfqzME=";
+    rev = "0cf6eafda249fc99cee2df0fb57a5c5f38e92f93";
+    hash = "sha256-PBsygYaIS45t2Br3YnIEbNSQcvxuL8JdUaDoHI/2tRY=";
   };
 
   nativeBuildInputs = [
