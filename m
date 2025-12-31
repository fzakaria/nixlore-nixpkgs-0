From: "Denperidge" <cat@denperidge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-vackup: 0-unstable-2024-11-01 -> 0-unstable-2025-12-02
Date: Wed, 31 Dec 2025 10:26:26 +0000
Message-ID: <475549.patch.18ba75704faa@nixpkgs.nixlore.dev>
In-Reply-To: <475549@nixpkgs.nixlore.dev>
References: <475549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475549/commits/18ba75704faa989355f97e7858fb7167cf67df32
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-vackup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-vackup/package.nix b/pkgs/by-name/do/docker-vackup/package.nix
index c3f8cbde0c99..d57adcf6a608 100644
--- a/pkgs/by-name/do/docker-vackup/package.nix
+++ b/pkgs/by-name/do/docker-vackup/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "docker-vackup";
-  version = "0-unstable-2024-11-01";
+  version = "0-unstable-2025-12-02";
 
   src = fetchFromGitHub {
     owner = "BretFisher";
     repo = "docker-vackup";
-    rev = "2a8a73136302af0bebeb7f210fc14be868ab2958";
-    hash = "sha256-/iMQNnkRNTMiw+E6Wv/WatRB0DnapOVWqqszluUFed4=";
+    rev = "c57d5b8155bb65e080bf4c2d8841c8781e68f9ef";
+    hash = "sha256-nalBD4RCOFyZrNjuuK5leqHfolBvIZ0YMtSTO744Zqs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
