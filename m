From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profanity: update website
Date: Tue, 09 Dec 2025 17:08:50 +0000
Message-ID: <469353.patch.f41b15513526@nixpkgs.nixlore.dev>
In-Reply-To: <469353@nixpkgs.nixlore.dev>
References: <469353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469353/commits/f41b15513526be50afcc2c17a051b3a47a635014
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.profanity.im/ shows a parking page for an unregistered domain. The project home page is now at https://profanity-im.github.io
---
 .../networking/instant-messengers/profanity/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index 6f0c7267417a..141d18ab01b1 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
   LC_ALL = "en_US.utf8";
 
   meta = with lib; {
-    homepage = "http://www.profanity.im/";
+    homepage = "https://profanity-im.github.io";
     description = "Console based XMPP client";
     mainProgram = "profanity";
     longDescription = ''
