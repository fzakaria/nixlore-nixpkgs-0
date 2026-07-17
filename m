From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svix-server: 1.96.1 -> 2.9.0
Date: Fri, 17 Jul 2026 12:22:05 +0000
Message-ID: <542930.patch.b1e28fa3483c@nixpkgs.nixlore.dev>
In-Reply-To: <542930@nixpkgs.nixlore.dev>
References: <542930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542930/commits/b1e28fa3483caebddd7d96bcb77e02a5aa81b3b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svix-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svix-server/package.nix b/pkgs/by-name/sv/svix-server/package.nix
index e2c67a77aab1..804a65f46a60 100644
--- a/pkgs/by-name/sv/svix-server/package.nix
+++ b/pkgs/by-name/sv/svix-server/package.nix
@@ -10,18 +10,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "svix-server";
-  version = "1.96.1";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "svix";
     repo = "svix-webhooks";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NRzumAmgpqCfoLC0s6cAUcQYCFMFD6MElhDFpW79CQs=";
+    hash = "sha256-4sW/ypkiL9I4jiiF31mpJpfcM5QGJNpTD+cZL5gG6pA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/server";
 
-  cargoHash = "sha256-IZ3YPEU4QpTia3ekvr1AQDZCrg4xUmEj82ZU0y/dDzM=";
+  cargoHash = "sha256-tI/MJzdV2CJPGzQMPYmWs+D/xqYGl6RH3WBMcylZ97o=";
 
   nativeBuildInputs = [ pkg-config ];
 
