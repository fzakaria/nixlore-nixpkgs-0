From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] layerx: 1.6.1 -> 1.6.2
Date: Fri, 09 Oct 2026 08:30:13 +0000
Message-ID: <572054.patch.7642ae6b727f@nixpkgs.nixlore.dev>
In-Reply-To: <572054@nixpkgs.nixlore.dev>
References: <572054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572054/commits/7642ae6b727f501f1dd79851d8ad7134382acbdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/layerx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/layerx/package.nix b/pkgs/by-name/la/layerx/package.nix
index 41116246a0ac..c12ee663f415 100644
--- a/pkgs/by-name/la/layerx/package.nix
+++ b/pkgs/by-name/la/layerx/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "layerx";
-  version = "1.6.1";
+  version = "1.6.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deveshctl";
     repo = "layerx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7GBJzcW/2SXx8Id+ke+ktLDFRv0nWgqLA/UrOl0Bn5k=";
+    hash = "sha256-7E27ld6nrfJFLjsWF/LwaR224nyQysH+h0Z3gBkxH4g=";
   };
 
-  vendorHash = "sha256-7wbyz6fKB3HMFhKJVIWrOIczLfqF4yInyszdh2Ky8WU=";
+  vendorHash = "sha256-xTq1p7/0puYIGgTX4eCsDwLNdN+6KqAsNLWqeOlWqXE=";
 
   ldflags = [
     "-s"
