From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] python3Packages.oauth2-client: Remove kranzes from maintainers
Date: Thu, 15 Jan 2026 09:09:34 +0000
Message-ID: <480301.patch.0799c1680fd7@nixpkgs.nixlore.dev>
In-Reply-To: <480301@nixpkgs.nixlore.dev>
References: <480301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480301/commits/0799c1680fd72f6d94ac1ad1b5b31adf6abb8079
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oauth2-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oauth2-client/default.nix b/pkgs/development/python-modules/oauth2-client/default.nix
index dc258aba198a..14874fd873cb 100644
--- a/pkgs/development/python-modules/oauth2-client/default.nix
+++ b/pkgs/development/python-modules/oauth2-client/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     description = "Client library for OAuth2";
     homepage = "https://pypi.org/project/oauth2-client/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kranzes ];
+    maintainers = [ ];
   };
 }
