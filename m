From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helio-workstation: 3.16 -> 3.17
Date: Tue, 09 Dec 2025 15:54:36 +0000
Message-ID: <469319.patch.806f16839c7a@nixpkgs.nixlore.dev>
In-Reply-To: <469319@nixpkgs.nixlore.dev>
References: <469319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469319/commits/806f16839c7af810b48c0055c1de3daa059c9ac1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helio-workstation/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/helio-workstation/package.nix b/pkgs/by-name/he/helio-workstation/package.nix
index f1e6556686ce..5a9dd02687e2 100644
--- a/pkgs/by-name/he/helio-workstation/package.nix
+++ b/pkgs/by-name/he/helio-workstation/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation rec {
   pname = "helio-workstation";
-  version = "3.16";
+  version = "3.17";
 
   src = fetchFromGitHub {
     owner = "helio-fm";
     repo = "helio-workstation";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-JzJA9Y710upgzvsgPEV9QzpRUTYI0i2yi6thnUAcrL0=";
+    hash = "sha256-uEo4dxwc1HksYGU5ssYp3rLugszSir2kKo4XxgqvSno=";
   };
 
   buildInputs = [
