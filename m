From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.macaulay2: 1.26.06 -> 1.26.11
Date: Wed, 25 Nov 2026 21:32:21 +0000
Message-ID: <593302.patch.82b2983736f6@nixpkgs.nixlore.dev>
In-Reply-To: <593302@nixpkgs.nixlore.dev>
References: <593302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593302/commits/82b2983736f643cffcf3d5bb1fa65a68f6466289
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/macaulay2/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
index f4efd27905f4..bd6ab2d9cf10 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
@@ -6,7 +6,7 @@
   macaulay2,
 }:
 let
-  version = "1.26.06";
+  version = "1.26.11";
 
   # we don't need the whole (rather large) repo
   src = fetchFromGitHub {
