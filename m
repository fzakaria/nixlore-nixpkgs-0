From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.prefect: 3.9.1 -> 3.9.2
Date: Wed, 11 Nov 2026 00:19:38 +0000
Message-ID: <586494.patch.23f307902831@nixpkgs.nixlore.dev>
In-Reply-To: <586494@nixpkgs.nixlore.dev>
References: <586494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586494/commits/23f307902831add519fb415280e6a25a017032f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PrefectHQ/prefect/compare/3.9.1...3.9.2

Changelog: https://github.com/PrefectHQ/prefect/releases/tag/3.9.2
---
 pkgs/development/python-modules/prefect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 0ae152b0f760..476efe16300b 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -92,14 +92,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prefect";
-  version = "3.9.1";
+  version = "3.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "prefect";
     tag = finalAttrs.version;
-    hash = "sha256-P99agVyJ7frOKP8JI4ZiGkd3WaV7mmPVCCrvK1yAxxQ=";
+    hash = "sha256-Mu299fagUGz+8/jjWK364EfhNl7fZHhK0LsOk/Hu7fE=";
   };
 
   postPatch = ''
