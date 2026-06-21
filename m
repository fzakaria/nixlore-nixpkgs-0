From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zef: 1.0.0 -> 1.1.3
Date: Sun, 21 Jun 2026 13:44:58 +0000
Message-ID: <533924.patch.c22d3a9b94ab@nixpkgs.nixlore.dev>
In-Reply-To: <533924@nixpkgs.nixlore.dev>
References: <533924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533924/commits/c22d3a9b94abf1d88bffe235e3ace0f8f5b1cbf4
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/zef.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/zef.nix b/pkgs/development/interpreters/rakudo/zef.nix
index c7e1c11d3ae5..e2a326d753b8 100644
--- a/pkgs/development/interpreters/rakudo/zef.nix
+++ b/pkgs/development/interpreters/rakudo/zef.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zef";
-  version = "1.0.0";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "ugexe";
     repo = "zef";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TUsEevaxB8DYMNhAsF8qFf1owv5ML8xSyGS9C0IkfbI=";
+    hash = "sha256-RJvSqK3RdIJaeyZ6463pSQjoh96ZBszAuJASnUGduuY=";
   };
 
   nativeBuildInputs = [
