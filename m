From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirth: use pname instead of name
Date: Mon, 10 Aug 2026 09:18:35 +0000
Message-ID: <551068.patch.4873778b356d@nixpkgs.nixlore.dev>
In-Reply-To: <551068@nixpkgs.nixlore.dev>
References: <551068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551068/commits/4873778b356d18b9fe479c4d1f64e63e785f8e9f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index 031fb321fd92..d77dae2f08e1 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -7,7 +7,7 @@
 }:
 
 stdenv.mkDerivation {
-  name = "mirth";
+  pname = "mirth";
   version = "0-unstable-2026-05-28";
 
   src = fetchFromSourcehut {
