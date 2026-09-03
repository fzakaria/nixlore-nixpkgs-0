From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruri: 3.9.3 -> 3.9.5
Date: Thu, 03 Sep 2026 11:37:38 +0000
Message-ID: <559498.patch.f1226b081903@nixpkgs.nixlore.dev>
In-Reply-To: <559498@nixpkgs.nixlore.dev>
References: <559498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559498/commits/f1226b0819033feb1cdae555724604d3b5031930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruri/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
index bca2585843d9..d9908eab4453 100644
--- a/pkgs/by-name/ru/ruri/package.nix
+++ b/pkgs/by-name/ru/ruri/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ruri";
-  version = "3.9.3";
+  version = "3.9.5";
 
   src = fetchFromGitHub {
     owner = "RuriOSS";
     repo = "ruri";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cFHbsaZwxu2ABAln5hGDSOib11M/1/4OeXz2EKXFlZI=";
+    hash = "sha256-eiljz0atD2lmgl4emoCw9xWsqm/cXP8QEj7AfcyHaSE=";
   };
 
   buildInputs = [
