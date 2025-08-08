From: "Joey Ekstrom" <joey@ekstech.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tsduck: 3.40-4165 -> 3.41-4299
Date: Fri, 08 Aug 2025 22:32:29 +0000
Message-ID: <432115.patch.96ad01672a37@nixpkgs.nixlore.dev>
In-Reply-To: <432115@nixpkgs.nixlore.dev>
References: <432115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432115/commits/96ad01672a37ee9645f99ca76cef0f2c56b949fd
X-GitHub-Login: jcekstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsduck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
index 21e3d9bd7bf1..4d0e5850648b 100644
--- a/pkgs/by-name/ts/tsduck/package.nix
+++ b/pkgs/by-name/ts/tsduck/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tsduck";
-  version = "3.40-4165";
+  version = "3.41-4299";
 
   src = fetchFromGitHub {
     owner = "tsduck";
     repo = "tsduck";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-bFnsGoElXeStIX5KwonJuF0x7DDzhzq+3oygkUOmZE0=";
+    sha256 = "sha256-nBPYKzb6GeBC7tTZgHLp1nAQM9SKpGhU/nHUJqT5TrY=";
   };
 
   nativeBuildInputs = [
