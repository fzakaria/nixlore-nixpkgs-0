From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phx-class-registry: 5.2.2 -> 6.0.0
Date: Mon, 09 Nov 2026 09:54:26 +0000
Message-ID: <585355.patch.611721408760@nixpkgs.nixlore.dev>
In-Reply-To: <585355@nixpkgs.nixlore.dev>
References: <585355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585355/commits/6117214087603e7f429af4410276289914491dd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/phx-class-registry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index fb65ce6c85b3..39ca62bcef15 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "phx-class-registry";
-  version = "5.2.2";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "todofixthis";
     repo = "class-registry";
     tag = finalAttrs.version;
-    hash = "sha256-lZxnZiCR2ZhEUTKH8Udmcp6VvISregGSBmwt5cqdQqo=";
+    hash = "sha256-F6AR1D65HXp1VJCHiEj4OMe2eASitN5+Mulk1m8nBCQ=";
   };
 
   build-system = [ hatchling ];
