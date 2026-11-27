From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hydropeak-opendata: 0.3.0 -> 0.4.1
Date: Fri, 27 Nov 2026 12:48:31 +0000
Message-ID: <594082.patch.e9bb7e15155a@nixpkgs.nixlore.dev>
In-Reply-To: <594082@nixpkgs.nixlore.dev>
References: <594082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594082/commits/e9bb7e15155aebb31f1a2479faa4ebd0d56021d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/hydropeak-opendata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hydropeak-opendata/default.nix b/pkgs/development/python-modules/hydropeak-opendata/default.nix
index 5dccfbd11eb2..e6481f91f223 100644
--- a/pkgs/development/python-modules/hydropeak-opendata/default.nix
+++ b/pkgs/development/python-modules/hydropeak-opendata/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hydropeak-opendata";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Beat-YT";
     repo = "hydropeak-opendata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-09f8SjY3OEYU3PkOHFjsUmqKNw+hCi/ZY56f7UjZ7w0=";
+    hash = "sha256-ZCzLvkgNttcwI6G6DlJWKfxaJMNrnEQGngfflJlMo4w=";
   };
 
   build-system = [ hatchling ];
