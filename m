From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-ui-poll: 1.1.0 -> 1.2.0
Date: Wed, 02 Dec 2026 14:33:17 +0000
Message-ID: <596635.patch.aaa90516fa96@nixpkgs.nixlore.dev>
In-Reply-To: <596635@nixpkgs.nixlore.dev>
References: <596635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596635/commits/aaa90516fa96b6859d611bde094e377fd9bcab2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-ui-poll/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-ui-poll/default.nix b/pkgs/development/python-modules/jupyter-ui-poll/default.nix
index 9fa9fdc94efe..109cced9309a 100644
--- a/pkgs/development/python-modules/jupyter-ui-poll/default.nix
+++ b/pkgs/development/python-modules/jupyter-ui-poll/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "jupyter-ui-poll";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kirill888";
     repo = "jupyter-ui-poll";
     tag = "v${version}";
-    hash = "sha256-Q+y0Xr7wuo8ZwCHEELSi0QSXa8DLtfZ8XQc48eOk4bw=";
+    hash = "sha256-0uGcy5xqpv+POM7klW1cK2mNNWOATxUpkPLEi/s6WFw=";
   };
 
   build-system = [ flit-core ];
