From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackblur-go: 1.1.0 -> 1.1.1
Date: Tue, 19 May 2026 06:24:06 +0000
Message-ID: <521828.patch.2bafcb52ef44@nixpkgs.nixlore.dev>
In-Reply-To: <521828@nixpkgs.nixlore.dev>
References: <521828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521828/commits/2bafcb52ef44f7005763effd20cb7d250ae5edfb
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackblur-go/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stackblur-go/package.nix b/pkgs/by-name/st/stackblur-go/package.nix
index 4d77318f52ce..9ca9dd3757fe 100644
--- a/pkgs/by-name/st/stackblur-go/package.nix
+++ b/pkgs/by-name/st/stackblur-go/package.nix
@@ -6,21 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "stackblur-go";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "esimov";
     repo = "stackblur-go";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-y1Fov81mholhz+bLRYl+G7jhzcsFS5TUjQ3SUntD8E0=";
+    hash = "sha256-PGYMqpk98bGJSZbyYBcZBqaPS3syfYSOymq33C+DxNM=";
   };
 
   vendorHash = null;
 
-  postInstall = ''
-    mv $out/bin/cmd $out/bin/stackblur
-  '';
-
   ldflags = [
     "-s"
     "-w"
