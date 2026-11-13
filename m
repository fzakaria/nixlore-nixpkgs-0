From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.11.10 -> 2026.11.12
Date: Fri, 13 Nov 2026 08:47:00 +0000
Message-ID: <587562.patch.4ef2fc5bf6e2@nixpkgs.nixlore.dev>
In-Reply-To: <587562@nixpkgs.nixlore.dev>
References: <587562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587562/commits/4ef2fc5bf6e24f0b755d333338154a99ce9598be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index fbc6b30a5f53..72a93af3683b 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.11.10";
+  version = "2026.11.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-KyUkun6BX7F2woQATPOr4JEW5ttxXOKCa3OqTa9y+4A=";
+    hash = "sha256-6uuUNt5cXzBQXpntMl1mczv0g9f3j2qitbPUtU7Gc0U=";
   };
 
   build-system = [ hatchling ];
