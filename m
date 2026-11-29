From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uncrustify: 0.83.0 -> 0.84.0
Date: Sun, 29 Nov 2026 12:48:47 +0000
Message-ID: <595022.patch.f22ac2f37ae0@nixpkgs.nixlore.dev>
In-Reply-To: <595022@nixpkgs.nixlore.dev>
References: <595022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595022/commits/f22ac2f37ae0555779905677976c90cb532316bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uncrustify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/uncrustify/package.nix b/pkgs/by-name/un/uncrustify/package.nix
index 05a475933d39..fe9733995199 100644
--- a/pkgs/by-name/un/uncrustify/package.nix
+++ b/pkgs/by-name/un/uncrustify/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uncrustify";
-  version = "0.83.0";
+  version = "0.84.0";
 
   src = fetchFromGitHub {
     owner = "uncrustify";
     repo = "uncrustify";
     rev = "uncrustify-${finalAttrs.version}";
-    sha256 = "sha256-EcT9A9rQCfSqJqqhfdSIZP/29W+I+PHbfvqQ4Bsq5mE=";
+    sha256 = "sha256-5GWtlxllqKcLBLVajOX0y/tQK/7/6dnPvwcdqljr83Q=";
   };
 
   nativeBuildInputs = [
