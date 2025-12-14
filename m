From: "dai" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/oauth2-proxy: document new options as alternatives to `keyFile`
Date: Sun, 14 Dec 2025 16:24:27 +0000
Message-ID: <470783.patch.6ec00ed3889d@nixpkgs.nixlore.dev>
In-Reply-To: <470783@nixpkgs.nixlore.dev>
References: <470783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470783/commits/6ec00ed3889d217b32f6a93b9de9f14b098927f7
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/security/oauth2-proxy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
index 954ba7485535..452c61b60b54 100644
--- a/nixos/modules/services/security/oauth2-proxy.nix
+++ b/nixos/modules/services/security/oauth2-proxy.nix
@@ -187,7 +187,7 @@ in
       type = lib.types.nullOr lib.types.path;
       default = null;
       description = ''
-        Alternative to `clientSecret`: path to a file containing the OAuth Client Secret.
+        Alternative to `clientSecret` and `keyFile`: path to a file containing the OAuth Client Secret.
       '';
       example = "/run/keys/oauth2-client-secret";
     };
@@ -445,7 +445,7 @@ in
         type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
-          Alternative to `secret`: path to a file containing the cookie secret.
+          Alternative to `secret` and `keyFile`: path to a file containing the cookie secret.
         '';
         example = "/run/keys/oauth2-cookie-secret";
       };
