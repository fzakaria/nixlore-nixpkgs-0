From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evtx: 0.14.0 -> 0.15.1
Date: Tue, 03 Nov 2026 23:20:25 +0000
Message-ID: <582879.patch.5ee0694cfa01@nixpkgs.nixlore.dev>
In-Reply-To: <582879@nixpkgs.nixlore.dev>
References: <582879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582879/commits/5ee0694cfa0110e1c87e2f3544dbc1fb386f527d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evtx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ev/evtx/package.nix b/pkgs/by-name/ev/evtx/package.nix
index cc3487e4cc17..c3257c2d1784 100644
--- a/pkgs/by-name/ev/evtx/package.nix
+++ b/pkgs/by-name/ev/evtx/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "evtx";
-  version = "0.14.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "omerbenamram";
     repo = "evtx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DBFt0nvbM8IK4TgveVBq5E38iO1GqtoLnZuP4GvqX9U=";
+    hash = "sha256-wxymL5X68WtXnrb9h+FcMFx0hfaVKtIrjsejv/y/k2k=";
   };
 
-  cargoHash = "sha256-mOrgicTOwia1gZcz4vvtoIak0tqZAD8zWKoX85FazWU=";
+  cargoHash = "sha256-PkZ07UwtZRTPHvWSfeuDj0iuu7eU3aIeYgxg4NWtp2I=";
 
   postPatch = ''
     # CLI tests will fail in the sandbox
