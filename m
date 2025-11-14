From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-11-11 -> 0-unstable-2025-11-14
Date: Fri, 14 Nov 2025 03:36:12 +0000
Message-ID: <461451.patch.ecae27e4318d@nixpkgs.nixlore.dev>
In-Reply-To: <461451@nixpkgs.nixlore.dev>
References: <461451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461451/commits/ecae27e4318d8943304c403f9b9c247944d61d0f
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 74102aede12c..4395c70bb2ef 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-11-11";
+  version = "0-unstable-2025-11-14";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "2273498a2d97d73b19a60e611899073329499d23";
-    hash = "sha256-L+zmAq1efNv77jogWRdUqt6MmFV3zO5mUiUwnozOqZw=";
+    rev = "83a038148a44242ab39430d41d88e862f782e796";
+    hash = "sha256-dRHnDRMVObcE26MrD8DCdkdMrxhHYIBF+ZGJTfsrxNs=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
