From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] grimmory: fix nixos manual build
Date: Wed, 05 Aug 2026 21:44:58 +0000
Message-ID: <549682.patch.dc201f649748@nixpkgs.nixlore.dev>
In-Reply-To: <549682@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682/commits/dc201f649748659549eded2c29d0023f62b27c23
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/grimmory.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
index 76846271277e..604e578cc942 100644
--- a/nixos/modules/services/web-apps/grimmory.nix
+++ b/nixos/modules/services/web-apps/grimmory.nix
@@ -60,6 +60,7 @@ in
     booksDir = mkOption {
       description = "Path to root directory of book library.";
       default = "${cfg.stateDir}/books";
+      defaultText = "\${cfg.stateDir}/books";
       type = types.str;
       example = "/books";
     };
@@ -67,6 +68,7 @@ in
     bookdropDir = mkOption {
       description = "Path to directory where Grimmory watches for books to import. (`APP_BOOKDROP_FOLDER`)";
       default = "${cfg.stateDir}/bookdrop";
+      defaultText = "\${cfg.stateDir}/bookdrop";
       type = types.str;
       example = "/bookdrop";
     };
