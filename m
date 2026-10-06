From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartufo: 6.0.0 -> 6.0.1
Date: Tue, 06 Oct 2026 06:14:08 +0000
Message-ID: <570778.patch.98fc1c880cf2@nixpkgs.nixlore.dev>
In-Reply-To: <570778@nixpkgs.nixlore.dev>
References: <570778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570778/commits/98fc1c880cf29b3512d81a29c962880958be422f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/godaddy/tartufo/blob/refs/tags/v6.0.1/CHANGELOG.md
---
 pkgs/by-name/ta/tartufo/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tartufo/package.nix b/pkgs/by-name/ta/tartufo/package.nix
index fdbaa689663e..30b103c89c10 100644
--- a/pkgs/by-name/ta/tartufo/package.nix
+++ b/pkgs/by-name/ta/tartufo/package.nix
@@ -6,18 +6,20 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "tartufo";
-  version = "6.0.0";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "godaddy";
     repo = "tartufo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GWxDGsoWVKjg/2zTPx+xsMmrBp6yAC5pq5/AALmY7No=";
+    hash = "sha256-P+7BtqV4s+Z92PApuNYjTCjzAiKFUCx8sc1qkecEG4k=";
   };
 
   pythonRelaxDeps = [
     "cached-property"
+    "gitpython"
+    "pygit2"
     "tomlkit"
   ];
 
