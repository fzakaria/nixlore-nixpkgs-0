From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mwclient: adopt
Date: Thu, 16 Jul 2026 22:46:32 +0000
Message-ID: <542741.patch.e8232cbe37d8@nixpkgs.nixlore.dev>
In-Reply-To: <542741@nixpkgs.nixlore.dev>
References: <542741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542741/commits/e8232cbe37d80c3b8ada444cd842299ef86057d6
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mwclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mwclient/default.nix b/pkgs/development/python-modules/mwclient/default.nix
index 5a8442963d60..51a51eb8a7f4 100644
--- a/pkgs/development/python-modules/mwclient/default.nix
+++ b/pkgs/development/python-modules/mwclient/default.nix
@@ -47,6 +47,6 @@ buildPythonPackage rec {
     description = "Python client library to the MediaWiki API";
     license = lib.licenses.mit;
     homepage = "https://github.com/mwclient/mwclient";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.klea ];
   };
 }
