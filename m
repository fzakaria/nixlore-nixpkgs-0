From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttt: 1.12.0 -> 1.14.0
Date: Wed, 25 Nov 2026 21:37:45 +0000
Message-ID: <593308.patch.51d1cbc95263@nixpkgs.nixlore.dev>
In-Reply-To: <593308@nixpkgs.nixlore.dev>
References: <593308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593308/commits/51d1cbc95263d82b93a0f2b685c20df2def73dad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttt/package.nix b/pkgs/by-name/tt/ttt/package.nix
index a1b66c53d5ca..d33dabdb95ea 100644
--- a/pkgs/by-name/tt/ttt/package.nix
+++ b/pkgs/by-name/tt/ttt/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "ttt";
-  version = "1.12.0";
+  version = "1.14.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "eugenioenko";
     repo = "ttt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ne9FApvOq3RhlcTN7joHzdcNDra/3QJqtg5ZtDWcqL4=";
+    hash = "sha256-uMK7OuJRV+Ebxha689ik+aROyF6CHZ9H5VBFCAunQpU=";
   };
 
-  vendorHash = "sha256-Snis8gmPqxuuO9+RJxEasHlUg5GVdV6GgNH4UTkCBvs=";
+  vendorHash = "sha256-orFRORMZ46xHomy0R/98/ENAFNc6J8WbAVo4tFmD5Vo=";
 
   ldflags = [
     "-s"
