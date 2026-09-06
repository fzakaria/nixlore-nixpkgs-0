From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdoc: 0.30.7 -> 1.0.0
Date: Sun, 06 Sep 2026 01:56:19 +0000
Message-ID: <560389.patch.6279d186575e@nixpkgs.nixlore.dev>
In-Reply-To: <560389@nixpkgs.nixlore.dev>
References: <560389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560389/commits/6279d186575e3411adeb21350a686a1b973007f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmdoc/package.nix b/pkgs/by-name/mm/mmdoc/package.nix
index 247971cc9094..d69d369848d3 100644
--- a/pkgs/by-name/mm/mmdoc/package.nix
+++ b/pkgs/by-name/mm/mmdoc/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmdoc";
-  version = "0.30.7";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "ryantm";
     repo = "mmdoc";
     tag = finalAttrs.version;
-    hash = "sha256-gKqVduAEjC/OOl8btGhrpvo7fK/zJyv6F5BdZyc+E/4=";
+    hash = "sha256-S3NmAsJunD9sxV4DPhfiK5PEuC0wDLZTzGviUUtnQC0=";
   };
 
   nativeBuildInputs = [
