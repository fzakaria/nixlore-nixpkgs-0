From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanban: 0.9.0 -> 0.13.1
Date: Sun, 29 Nov 2026 07:08:32 +0000
Message-ID: <594918.patch.2d19b0a28b54@nixpkgs.nixlore.dev>
In-Reply-To: <594918@nixpkgs.nixlore.dev>
References: <594918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594918/commits/2d19b0a28b545d659162a28fea72ac31ac19710f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanban/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index 715479eac2c5..8fada6f6e6ba 100644
--- a/pkgs/by-name/ka/kanban/package.nix
+++ b/pkgs/by-name/ka/kanban/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanban";
-  version = "0.9.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "kanban-rs";
     repo = "kanban";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g9gpnYLuK7sIJ6HFz5aG9LcsHvb1NLuSRCz4+XwRwIc=";
+    hash = "sha256-DI1siH2NILXwhRqivYcsX1Lv4FUPOQQQfkJv3IibKSg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.GIT_COMMIT_HASH = finalAttrs.src.rev;
 
-  cargoHash = "sha256-hiVIgX/GNGsXoCrDECnML0EDCTHu9zKaGFduwT/20uY=";
+  cargoHash = "sha256-VwEGSk2WEWdaCbVia7KbnopJlByLkFGfVwDAK87ILfc=";
 
   passthru.updateScript = nix-update-script { };
 
