From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/90] nixos/paisa: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:35 +0000
Message-ID: <450933.patch.b46ef290be46@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/b46ef290be460536e1edeac3500bae0855ce5f25
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paisa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/paisa.nix b/nixos/modules/services/misc/paisa.nix
index c4d8fe6c238e..3a144defc745 100644
--- a/nixos/modules/services/misc/paisa.nix
+++ b/nixos/modules/services/misc/paisa.nix
@@ -73,7 +73,7 @@ in
         freeformType = settingsFormat.type;
         options = {
           dataDir = lib.mkOption {
-            type = lib.types.str;
+            type = lib.types.path;
             default = "/var/lib/paisa/";
             description = "Path to paisa data directory.";
           };
