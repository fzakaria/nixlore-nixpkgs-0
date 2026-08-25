From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: 6.3.0 -> 6.2.3
Date: Tue, 25 Aug 2026 05:00:40 +0000
Message-ID: <556307.patch.bd8468f61c7e@nixpkgs.nixlore.dev>
In-Reply-To: <556307@nixpkgs.nixlore.dev>
References: <556307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556307/commits/bd8468f61c7eb5335f9353fe650aa9344e79c3c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 054c708a449e..a9d6943390b1 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -16,16 +16,16 @@ in
 
 buildNpmPackage rec {
   pname = "mattermost-desktop";
-  version = "6.3.0";
+  version = "6.2.3";
 
   src = fetchFromGitHub {
     owner = "mattermost";
     repo = "desktop";
     tag = "v${version}";
-    hash = "sha256-aDYmnFb0CJDF/M1ca/6YkKTBcTC56+zpe9iqtRR0cpU=";
+    hash = "sha256-P3JTydYqTBQGcjDbd18N4vL2pBRmoDFA3XeZwXie8PQ=";
   };
 
-  npmDepsHash = "sha256-nNKfzPKA0kjki169u/qe5r6rrVbVi3+0nkVj6niS+/c=";
+  npmDepsHash = "sha256-D3piQjVpVywlcvVOnETd6tkpVwmMkLzblNcDRqHH7cE=";
   npmBuildScript = "build-prod";
   makeCacheWritable = true;
 
