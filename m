From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hypre: 3.0.0 -> 3.1.0
Date: Mon, 09 Mar 2026 17:05:03 +0000
Message-ID: <498288.patch.95e3fc7861ec@nixpkgs.nixlore.dev>
In-Reply-To: <498288@nixpkgs.nixlore.dev>
References: <498288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498288/commits/95e3fc7861eceef178cf46a7ec9384a03ba99426
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypre/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypre/package.nix b/pkgs/by-name/hy/hypre/package.nix
index 34cc564db103..24acd5d594f5 100644
--- a/pkgs/by-name/hy/hypre/package.nix
+++ b/pkgs/by-name/hy/hypre/package.nix
@@ -26,13 +26,13 @@ assert lib.elem precision [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypre";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "hypre-space";
     repo = "hypre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zu9YWfBT2WJxPg6JHrXjZWRM9Ai1p28EpvAx6xfdPsY=";
+    hash = "sha256-U+6PUlrTY4ewS6vOSusRerqh9Jw6TX5A+Y08pfcIvZU=";
   };
 
   outputs = [
