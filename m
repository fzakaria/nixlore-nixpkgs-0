From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdrkit: 1.1.11-4 -> 1.1.11-5
Date: Wed, 19 Aug 2026 12:16:18 +0000
Message-ID: <554275.patch.f36c1d90f539@nixpkgs.nixlore.dev>
In-Reply-To: <554275@nixpkgs.nixlore.dev>
References: <554275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554275/commits/f36c1d90f539a161504a651b3b1eb2128f6cf282
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cd/cdrkit/package.nix b/pkgs/by-name/cd/cdrkit/package.nix
index 7a98a58240ae..13171bc51fbd 100644
--- a/pkgs/by-name/cd/cdrkit/package.nix
+++ b/pkgs/by-name/cd/cdrkit/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdrkit";
-  version = "1.1.11-4";
+  version = "1.1.11-5";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "cdrkit";
     rev = "debian/9%${finalAttrs.version}";
-    hash = "sha256-oOqvSA2MAURf0YOrWM5Ft6Ln43gXw7SEvNxxRrDs8sI=";
+    hash = "sha256-47aZEk5zwaPmzEZxEeLes5hE5Byv/SYoWDn4pq86UW4=";
   };
 
   patches = [
