From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/90] nixos/outline: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:58 +0000
Message-ID: <450933.patch.391514876439@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/3915148764393645c151a92bcf5d460b656e6851
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/outline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
index e61ef35df28e..a572975cef83 100644
--- a/nixos/modules/services/web-apps/outline.nix
+++ b/nixos/modules/services/web-apps/outline.nix
@@ -69,7 +69,7 @@ in
     #
 
     secretKeyFile = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/outline/secret_key";
       description = ''
         File path that contains the application secret key. It must be 32
@@ -79,7 +79,7 @@ in
     };
 
     utilsSecretFile = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/outline/utils_secret";
       description = ''
         File path that contains the utility secret key. If the file does not
