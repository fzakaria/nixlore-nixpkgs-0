From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.renault-api: 0.5.8 -> 0.5.9
Date: Wed, 20 May 2026 11:07:52 +0000
Message-ID: <522206.patch.bc514d5137a5@nixpkgs.nixlore.dev>
In-Reply-To: <522206@nixpkgs.nixlore.dev>
References: <522206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522206/commits/bc514d5137a51c3eef856e488ce9f872e333824e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/renault-api/compare/v0.5.8...v0.5.9

Changelog: https://github.com/hacf-fr/renault-api/releases/tag/v0.5.9
---
 pkgs/development/python-modules/renault-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index 978dfc6425dd..c04a825a67ef 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "renault-api";
-  version = "0.5.8";
+  version = "0.5.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "renault-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ZvMrEe3qgtMpg49OLZH1YTXQKSGR8e3yaShghnyMv4=";
+    hash = "sha256-LaVSlVmqj4ZjtPntestr8NTV+YeGjzw+To+ZcQqkzOE=";
   };
 
   build-system = [ poetry-core ];
