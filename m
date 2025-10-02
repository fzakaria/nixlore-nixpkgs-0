From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 5.12.2 -> 5.12.3
Date: Thu, 02 Oct 2025 06:35:44 +0000
Message-ID: <447915.patch.4b2f5b073785@nixpkgs.nixlore.dev>
In-Reply-To: <447915@nixpkgs.nixlore.dev>
References: <447915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447915/commits/4b2f5b07378540eae7ca7160ce12510f6f9a3fb3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/prowler/compare/5.12.2...5.12.3

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/5.12.3
---
 pkgs/by-name/pr/prowler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index fdc7d914712c..5c43eb8885b3 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -21,14 +21,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "prowler";
-  version = "5.12.2";
+  version = "5.12.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = version;
-    hash = "sha256-HSMlWuwYc8m6WUNy0Ja5VuC2lbC3mbK2bPHNQY+nk0U=";
+    hash = "sha256-6RPtld95MauhCmSLrgncr4+s16z0PfmiiC6eAph8ZmI=";
   };
 
   pythonRelaxDeps = true;
