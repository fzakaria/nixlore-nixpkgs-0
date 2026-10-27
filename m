From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmbusmeters: 3.0.0 -> 3.1.0
Date: Tue, 27 Oct 2026 22:08:20 +0000
Message-ID: <579816.patch.30e46cf08440@nixpkgs.nixlore.dev>
In-Reply-To: <579816@nixpkgs.nixlore.dev>
References: <579816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579816/commits/30e46cf0844063079994aa1dde628a5a163908df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmbusmeters/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wm/wmbusmeters/package.nix b/pkgs/by-name/wm/wmbusmeters/package.nix
index 4c1f6f9da580..b5645999fbd2 100644
--- a/pkgs/by-name/wm/wmbusmeters/package.nix
+++ b/pkgs/by-name/wm/wmbusmeters/package.nix
@@ -20,13 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "wmbusmeters";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "wmbusmeters";
     repo = "wmbusmeters";
     tag = "${finalAttrs.version}";
-    hash = "sha256-kguAEWFRzdjsqgiXC7wrAkkR8qvE2ksOOhT7VrDzqc4=";
+    hash = "sha256-Gvd9zQiBjMx7uThb+OKUa2wyPtsWmGb06MHxy7YkSmM=";
 
     # need to fetch revision from git
     leaveDotGit = true;
