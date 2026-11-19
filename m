From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.oidc: 0.8.0 -> 0.10.0
Date: Thu, 19 Nov 2026 04:01:07 +0000
Message-ID: <590214.patch.b068158bfba7@nixpkgs.nixlore.dev>
In-Reply-To: <590214@nixpkgs.nixlore.dev>
References: <590214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590214/commits/b068158bfba796eddd20cb01ff1d44e6e3efd13f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/oidc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/oidc/package.nix b/pkgs/servers/http/nginx/modules/oidc/package.nix
index 6b90d7288bfb..bc5b7510807c 100644
--- a/pkgs/servers/http/nginx/modules/oidc/package.nix
+++ b/pkgs/servers/http/nginx/modules/oidc/package.nix
@@ -7,14 +7,14 @@
 }:
 mkNginxPlugin (finalAttrs: {
   pname = "oidc";
-  version = "0.8.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "kjdev";
     repo = "nginx-oidc";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-d1be3U7ybfYDCoLYdIDp9JEs29+NMFTr16SRj5vOX0w=";
+    hash = "sha256-jwTzUwkPUlnuZ497k8eae3vzjWlAllewngrtM5Bhv8g=";
   };
 
   buildInputs = [
