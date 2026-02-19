From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/45] profanity: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:37:18 +0000
Message-ID: <492165.patch.9dd651ee508e@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/9dd651ee508e92fbbd32dd1ef812be976b206009
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/profanity/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index 03be31854dbc..09aaac6e9ad1 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  LC_ALL = "en_US.utf8";
+  env.LC_ALL = "en_US.utf8";
 
   meta = {
     homepage = "https://profanity-im.github.io";
