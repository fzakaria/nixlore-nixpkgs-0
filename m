From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slixmpp-omemo: 2.1.0 -> 2.2.0
Date: Sun, 10 May 2026 10:44:42 +0000
Message-ID: <518651.patch.0405900330db@nixpkgs.nixlore.dev>
In-Reply-To: <518651@nixpkgs.nixlore.dev>
References: <518651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518651/commits/0405900330dbd6537f35e156d5ca30ee17329727
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slixmpp-omemo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
index b5cd50447020..d725bd12ca37 100644
--- a/pkgs/development/python-modules/slixmpp-omemo/default.nix
+++ b/pkgs/development/python-modules/slixmpp-omemo/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "slixmpp-omemo";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Syndace";
     repo = "slixmpp-omemo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UL7rIzuG33yIB+mvgcgC19cBrNobLi15bRaJjWrDNF4=";
+    hash = "sha256-jecnNQu2FNG+d1FzXjLwmbgPi2oDovAAS/MopfY5+Bo=";
   };
 
   build-system = [ setuptools ];
