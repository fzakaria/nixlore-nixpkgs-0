From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.insteon-frontend-home-assistant: 0.7.0 -> 0.8.0
Date: Thu, 12 Nov 2026 05:41:30 +0000
Message-ID: <587036.patch.2d6d991d4f44@nixpkgs.nixlore.dev>
In-Reply-To: <587036@nixpkgs.nixlore.dev>
References: <587036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587036/commits/2d6d991d4f446d29aa7e29169e96653cf839dc4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../insteon-frontend-home-assistant/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
index 4ffacdfcf87a..6d9ed7b5de34 100644
--- a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
+++ b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "insteon-frontend-home-assistant";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "insteon_frontend_home_assistant";
     inherit version;
-    hash = "sha256-mxG2uUozPwz58Grt2pGkCJ4LVtc+sZXJdy9XBxaoePo=";
+    hash = "sha256-HBkNkX61teEfzkWLVtwTVENitRbJ6uP30Q2FrjGZqjc=";
   };
 
   nativeBuildInputs = [ setuptools ];
