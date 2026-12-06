From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixbit: 1.6.3 -> 1.6.4
Date: Sun, 06 Dec 2026 06:10:21 +0000
Message-ID: <598218.patch.b180b74136a6@nixpkgs.nixlore.dev>
In-Reply-To: <598218@nixpkgs.nixlore.dev>
References: <598218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598218/commits/b180b74136a64429990fa54f4a8905544bcbc441
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixbit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
index e2775be40cc9..7def184b4748 100644
--- a/pkgs/by-name/ni/nixbit/package.nix
+++ b/pkgs/by-name/ni/nixbit/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nixbit";
-  version = "1.6.3";
+  version = "1.6.4";
 
   src = fetchFromGitHub {
     owner = "pbek";
     repo = "nixbit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aoxRsQdkLjUMmvl3x5I2sMWCMnO6uURDOAtBjz/0qIo=";
+    hash = "sha256-WNjR6qU3LMKwaD61TEiFwaIN4fU+ESWpU6jcSp9NNXk=";
   };
 
   nativeBuildInputs = [
