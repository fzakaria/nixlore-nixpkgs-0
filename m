From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] velocity: 3.4.0-unstable-2025-05-09 -> 3.4.0-unstable-2025-05-21
Date: Sun, 10 Aug 2025 15:18:52 +0000
Message-ID: <432549.patch.b8e6c9872597@nixpkgs.nixlore.dev>
In-Reply-To: <432549@nixpkgs.nixlore.dev>
References: <432549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432549/commits/b8e6c98725970afad6eae93fe7b615c02c69e1a5
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88831fdb91a287c3c425ef63651c89b9d6fdc579)
---
 pkgs/by-name/ve/velocity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 391cc5e91fd6..98322838b98a 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "3.4.0-unstable-2025-05-09";
+  version = "3.4.0-unstable-2025-05-21";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "e13c8c340f242d270b16ec6931d1ba94a9e8f1f3";
-    hash = "sha256-CJVUEwYnpXDaYgXoi1Qk0uyB/CHM3UDQzQfhtDxDKdE=";
+    rev = "678c7aa3a42aaf64b8b1b7df75e787cbec9fe2ad";
+    hash = "sha256-///JQxm+YlQQFyokqCoApxYCNVhvCK+XxwXM7psa+us=";
   };
 
   nativeBuildInputs = [
