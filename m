From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/90] nixos/repart-verity-store: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:36 +0000
Message-ID: <450933.patch.31ced316e564@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/31ced316e564ff61a519b41b1aca3b3135e59359
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/repart-verity-store.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
index b0b137789bec..654a04d774a0 100644
--- a/nixos/modules/image/repart-verity-store.nix
+++ b/nixos/modules/image/repart-verity-store.nix
@@ -47,7 +47,7 @@ in
     enable = lib.mkEnableOption "building images with a dm-verity protected nix store";
 
     ukiPath = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/EFI/Linux/${config.system.boot.loader.ukiFile}";
       defaultText = "/EFI/Linux/\${config.system.boot.loader.ukiFile}";
       description = ''
