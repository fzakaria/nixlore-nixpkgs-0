From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edwood: 0.3.1 -> 0.4.0
Date: Fri, 22 May 2026 12:02:07 +0000
Message-ID: <522994.patch.210a0011ce40@nixpkgs.nixlore.dev>
In-Reply-To: <522994@nixpkgs.nixlore.dev>
References: <522994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522994/commits/210a0011ce40956b190ffb9c11f6a8fec60f36d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edwood/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edwood/package.nix b/pkgs/by-name/ed/edwood/package.nix
index 86880ea5945d..bb2b5f945bd1 100644
--- a/pkgs/by-name/ed/edwood/package.nix
+++ b/pkgs/by-name/ed/edwood/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "edwood";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "rjkroege";
     repo = "edwood";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jKDwNq/iMFqVpPq14kZa+T5fES54f4BAujXUwGlbiTE=";
+    hash = "sha256-aPJpp4D5Ej2JLCwx0PiHDd7xrfYtX8bMWUWqJ1l9DqI=";
   };
 
-  vendorHash = "sha256-M7fa46BERNRHbCsAiGqt4GHVVTyrW6iIb6gRc4UuZxA=";
+  vendorHash = "sha256-4UcbGdE2/pzCnBGa6JSX+w4LW7nIGQpA2gq+PSWrwBs=";
 
   nativeBuildInputs = [
     makeWrapper
