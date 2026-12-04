From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dblab: 0.55.2 -> 0.55.3
Date: Fri, 04 Dec 2026 21:29:08 +0000
Message-ID: <597672.patch.335198ecc713@nixpkgs.nixlore.dev>
In-Reply-To: <597672@nixpkgs.nixlore.dev>
References: <597672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597672/commits/335198ecc7136312dfdb16809f5e10a688a71ccb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dblab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dblab/package.nix b/pkgs/by-name/db/dblab/package.nix
index 9c4ae5073414..601dd474b524 100644
--- a/pkgs/by-name/db/dblab/package.nix
+++ b/pkgs/by-name/db/dblab/package.nix
@@ -9,13 +9,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "dblab";
-  version = "0.55.2";
+  version = "0.55.3";
 
   src = fetchFromGitHub {
     owner = "danvergara";
     repo = "dblab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d7yz33ROUuYdLwUMo4JNUT+zSjBmRBgtiRrVJw+XoN0=";
+    hash = "sha256-V4xcwqw5bYnDC52rFWnfmmUXA2LjS7P0uhVOxBRsOYY=";
   };
 
   vendorHash = "sha256-7hVOl14LB2kZYoog82ZpKrd3/3fW0rzdtr53NlwnTjQ=";
