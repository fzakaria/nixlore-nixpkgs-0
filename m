From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitify: 7.8.0 -> 7.9.0
Date: Sun, 04 Oct 2026 23:32:35 +0000
Message-ID: <570316.patch.cb01cb6ed2ae@nixpkgs.nixlore.dev>
In-Reply-To: <570316@nixpkgs.nixlore.dev>
References: <570316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570316/commits/cb01cb6ed2aeb71946e02c3c6db726b52a100609
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
index 0126920b8f71..e4dc25526cac 100644
--- a/pkgs/by-name/gi/gitify/package.nix
+++ b/pkgs/by-name/gi/gitify/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitify";
-  version = "7.8.0";
+  version = "7.9.0";
 
   src = fetchFromGitHub {
     owner = "gitify-app";
     repo = "gitify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f/4EXNMtlh/8oHtKPtot3+fwlb7yx2tRtWcBSneImfI=";
+    hash = "sha256-yL4ORr0t8rxlWRmlmwiUVMPKo9TX7s6R9QiIH1mDaKU=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-E11bKKjN9axHkK8I1NVeetgPhl/1lqb79cPMBi5iDAc=";
+    hash = "sha256-qMDsulcZKttYtVAbx/RvwZgfUgQMqq7mIt/S5vP/rJ8=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
