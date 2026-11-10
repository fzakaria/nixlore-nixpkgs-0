From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uniex: 0.1.31 -> 0.1.32
Date: Tue, 10 Nov 2026 09:23:09 +0000
Message-ID: <586013.patch.b13972784d49@nixpkgs.nixlore.dev>
In-Reply-To: <586013@nixpkgs.nixlore.dev>
References: <586013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586013/commits/b13972784d49bb6fd24743babb4ead7744a307f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uniex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/uniex/package.nix b/pkgs/by-name/un/uniex/package.nix
index 75a4669db596..edb6af15508d 100644
--- a/pkgs/by-name/un/uniex/package.nix
+++ b/pkgs/by-name/un/uniex/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "uniex";
-  version = "0.1.31";
+  version = "0.1.32";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "uniex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OOu8AveAsxl9RBNmBxP5MxsQv7g6lUsneBIVdwybuSg=";
+    hash = "sha256-L1H23SHrYyEPqgPFHRapZKB9nW/vRwAw3ZopteBbeW8=";
   };
 
-  vendorHash = "sha256-UIzfdK573jKHCulmP/6YH9TeYd5xkopvwJzLa7QkOVg=";
+  vendorHash = "sha256-HKOHrrwhqgwlXIMMP/4IDcGrFXLAnrzVFwidK+3/5wQ=";
 
   ldflags = [
     "-s"
