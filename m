From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dblab: 0.55.1 -> 0.55.2
Date: Sun, 22 Nov 2026 07:38:55 +0000
Message-ID: <591627.patch.a05980393110@nixpkgs.nixlore.dev>
In-Reply-To: <591627@nixpkgs.nixlore.dev>
References: <591627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591627/commits/a059803931105f66ed09d0b4ec44a2a84737322e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dblab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dblab/package.nix b/pkgs/by-name/db/dblab/package.nix
index 3ea2e1896911..b305e16b1994 100644
--- a/pkgs/by-name/db/dblab/package.nix
+++ b/pkgs/by-name/db/dblab/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dblab";
-  version = "0.55.1";
+  version = "0.55.2";
 
   src = fetchFromGitHub {
     owner = "danvergara";
     repo = "dblab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c+Zwh4L/TuhxakQDOCZ3zOO/ZrqPaU4QD3IlhEVBkWE=";
+    hash = "sha256-d7yz33ROUuYdLwUMo4JNUT+zSjBmRBgtiRrVJw+XoN0=";
   };
 
   vendorHash = "sha256-7hVOl14LB2kZYoog82ZpKrd3/3fW0rzdtr53NlwnTjQ=";
