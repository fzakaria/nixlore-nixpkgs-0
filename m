From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revive: 1.17.0 -> 1.17.1
Date: Wed, 07 Oct 2026 13:19:06 +0000
Message-ID: <571316.patch.f38679223046@nixpkgs.nixlore.dev>
In-Reply-To: <571316@nixpkgs.nixlore.dev>
References: <571316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571316/commits/f38679223046018e5326a5e2210ae0535753bde1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
index 5b9c7e48b8a4..1d52fa9cad00 100644
--- a/pkgs/by-name/re/revive/package.nix
+++ b/pkgs/by-name/re/revive/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "revive";
-  version = "1.17.0";
+  version = "1.17.1";
 
   src = fetchFromGitHub {
     owner = "mgechev";
     repo = "revive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RbWpGQ5rGkp2yBZ42if3hYyelWEZg+hlelw3WQ1VFRg=";
+    hash = "sha256-3s12X7DhTSXzipkvBRlpMuAitS+mcx2GiKTd0drYapQ=";
 
     postFetch = ''
       # The repository currently has a 'v1' and 'V1' directory.
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-467AG0QMO565IBaUyZnqpUbLW6/J87x2b7zfbWqHecM=";
+  vendorHash = "sha256-zZWhcj8ZS0zUg3X43F+Umcw8NlUKrm/CXAedKchpuYE=";
 
   # Only build the revive package at the root.
   subPackages = [ "." ];
