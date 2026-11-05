From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecm: 0.35.1 -> 0.36.0
Date: Thu, 05 Nov 2026 02:12:01 +0000
Message-ID: <583429.patch.c710e864d8d1@nixpkgs.nixlore.dev>
In-Reply-To: <583429@nixpkgs.nixlore.dev>
References: <583429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583429/commits/c710e864d8d1be46edf4dec328ffc6cb47ace3d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubecm/package.nix b/pkgs/by-name/ku/kubecm/package.nix
index ed55452cab15..7467a29167e9 100644
--- a/pkgs/by-name/ku/kubecm/package.nix
+++ b/pkgs/by-name/ku/kubecm/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubecm";
-  version = "0.35.1";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "sunny0826";
     repo = "kubecm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5wTxVzpvwD6jx6Cfa0ChIi8wQCrnqzZM2jvwGpQdq50=";
+    hash = "sha256-oo6oKbeRBqqPoGX3HS3Z/cM6LO3GUj0BylUiV9IVdpo=";
   };
 
-  vendorHash = "sha256-TyJpFN8JEWpzCHKUX3iYUHhTOOAp5I1YEzhUkWPXx8A=";
+  vendorHash = "sha256-TqKVywWmMynVcqWjjE9j/mrrgCUVqRMqJZLDoNVgZF0=";
   ldflags = [
     "-s"
     "-w"
