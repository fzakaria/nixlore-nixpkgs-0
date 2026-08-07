From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] pidginPackages.purple-xmpp-http-upload: fix version date
Date: Fri, 07 Aug 2026 01:27:21 +0000
Message-ID: <550063.patch.99f2dda0e27f@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/99f2dda0e27f490f87f40a6cff56ad9a86987287
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Junker/purple-xmpp-http-upload/commit/f370b4a2c474c6fe4098d929d8b7c18aeba87b6b was made at 2021-10-04
---
 .../pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix
index 228e0d3cd537..544a4d183bcf 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-xmpp-http-upload/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "purple-xmpp-upload";
-  version = "unstable-2021-11-04";
+  version = "unstable-2021-10-04";
 
   src = fetchFromGitHub {
     owner = "Junker";
