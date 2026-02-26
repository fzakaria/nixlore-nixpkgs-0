From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galaxis: 1.11 -> 1.13
Date: Thu, 26 Feb 2026 08:30:56 +0000
Message-ID: <494289.patch.b905e78cd606@nixpkgs.nixlore.dev>
In-Reply-To: <494289@nixpkgs.nixlore.dev>
References: <494289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494289/commits/b905e78cd60624a030586cacc5028351c2e532f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galaxis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/galaxis/package.nix b/pkgs/by-name/ga/galaxis/package.nix
index c1a4fa52e2f0..c25ae4dfc9cf 100644
--- a/pkgs/by-name/ga/galaxis/package.nix
+++ b/pkgs/by-name/ga/galaxis/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "galaxis";
-  version = "1.11";
+  version = "1.13";
 
   src = fetchFromGitLab {
     owner = "esr";
     repo = "galaxis";
     rev = finalAttrs.version;
-    hash = "sha256-fSzifGoSdWyFGt99slzAsqCMDoeLbBqQGXujX8QAfGc=";
+    hash = "sha256-ZdCddbyWtF8dDAbU4M7snnegiFSEx1E0gKdDb5Xsre0=";
   };
 
   outputs = [
