From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] healthchecks: 4.4 -> 5.0.3
Date: Wed, 28 Oct 2026 23:49:21 +0000
Message-ID: <580302.patch.335d9d1ef087@nixpkgs.nixlore.dev>
In-Reply-To: <580302@nixpkgs.nixlore.dev>
References: <580302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580302/commits/335d9d1ef087aabe47ae1b9644fc852d991b95b2
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/healthchecks/healthchecks/releases/tag/v5.0.3
* diff: https://github.com/healthchecks/healthchecks/compare/v4.4...v5.0.3

Supersedes: #579098
---
 pkgs/by-name/he/healthchecks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
index 3b0b0b8342e4..4807f9844ab6 100644
--- a/pkgs/by-name/he/healthchecks/package.nix
+++ b/pkgs/by-name/he/healthchecks/package.nix
@@ -15,14 +15,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "healthchecks";
-  version = "4.4";
+  version = "5.0.3";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "healthchecks";
     repo = "healthchecks";
     tag = "v${version}";
-    sha256 = "sha256-4TG6K52sY2Cqu8K+9Gg2Zh1lL0tWQY9B+jKdDf1Vg+0=";
+    sha256 = "sha256-usTbAmxHr+B6pRKxtOsNobVyJr72sGvWq9kB7vbFRdA=";
   };
 
   propagatedBuildInputs = with py.pkgs; [
