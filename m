From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byobu: 6.13 -> 7.12
Date: Sun, 15 Feb 2026 06:33:29 +0000
Message-ID: <490585.patch.4ec20c665112@nixpkgs.nixlore.dev>
In-Reply-To: <490585@nixpkgs.nixlore.dev>
References: <490585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490585/commits/4ec20c6651127d1a5154b12324b8e6fd0ccf0ea7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/by/byobu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
index 95db27a77ca8..4434350916d4 100644
--- a/pkgs/by-name/by/byobu/package.nix
+++ b/pkgs/by-name/by/byobu/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "byobu";
-  version = "6.13";
+  version = "7.12";
 
   src = fetchFromGitHub {
     owner = "dustinkirkland";
     repo = "byobu";
     rev = finalAttrs.version;
-    hash = "sha256-h+3BEMfBRozmpqFNRyfKzjKgevaYm8v7DsJMwkhiCQ4=";
+    hash = "sha256-S/AXJ6i4Uk2xpkC24jz51uH4Pi6oJ1LRvOJDmEC1jQE=";
   };
 
   nativeBuildInputs = [
