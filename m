From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/90] nixos/mastodon: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:39 +0000
Message-ID: <450933.patch.fdbd4c484f8a@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/fdbd4c484f8a670147571b109bae043914e0fdc0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index c1582b3ee9ff..30194de74be0 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -415,7 +415,7 @@ in
           exist, it and this file will be created with a new keypair.
         '';
         default = "/var/lib/mastodon/secrets/vapid-public-key";
-        type = lib.types.str;
+        type = lib.types.path;
       };
 
       vapidPrivateKeyFile = lib.mkOption {
@@ -430,7 +430,7 @@ in
           private key.
         '';
         default = "/var/lib/mastodon/secrets/vapid-private-key";
-        type = lib.types.str;
+        type = lib.types.path;
       };
 
       localDomain = lib.mkOption {
@@ -451,7 +451,7 @@ in
           keys.
         '';
         default = "/var/lib/mastodon/secrets/active-record-encryption-deterministic-key";
-        type = lib.types.str;
+        type = lib.types.path;
       };
 
       activeRecordEncryptionKeyDerivationSaltFile = lib.mkOption {
@@ -466,7 +466,7 @@ in
           keys.
         '';
         default = "/var/lib/mastodon/secrets/active-record-encryption-key-derivation-salt";
-        type = lib.types.str;
+        type = lib.types.path;
       };
 
       activeRecordEncryptionPrimaryKeyFile = lib.mkOption {
@@ -481,7 +481,7 @@ in
           keys.
         '';
         default = "/var/lib/mastodon/secrets/active-record-encryption-primary-key";
-        type = lib.types.str;
+        type = lib.types.path;
       };
 
       secretKeyBaseFile = lib.mkOption {
@@ -494,7 +494,7 @@ in
           If this file does not exist, it will be created with a new secret key base.
         '';
         default = "/var/lib/mastodon/secrets/secret-key-base";
-        type = lib.types.str;
+        type = lib.types.path;
       };
 
       trustedProxy = lib.mkOption {
