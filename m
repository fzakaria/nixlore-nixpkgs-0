From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfripper: 1.21.1 -> 1.21.2
Date: Sun, 04 Oct 2026 14:02:05 +0000
Message-ID: <570151.patch.122fab154fbd@nixpkgs.nixlore.dev>
In-Reply-To: <570151@nixpkgs.nixlore.dev>
References: <570151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570151/commits/122fab154fbd72184e719261397166d066698dcb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Skyscanner/cfripper/compare/v1.21.1...v1.21.2

Changelog: https://github.com/Skyscanner/cfripper/releases/tag/v1.21.2
---
 pkgs/by-name/cf/cfripper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfripper/package.nix b/pkgs/by-name/cf/cfripper/package.nix
index fd6def17246a..47821c07c28c 100644
--- a/pkgs/by-name/cf/cfripper/package.nix
+++ b/pkgs/by-name/cf/cfripper/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cfripper";
-  version = "1.21.1";
+  version = "1.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "cfripper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9T1TK5jV6hxKSQzLd9eTVRfToesTWo1tniWdYFgL9Aw=";
+    hash = "sha256-78CC57i/1mW8UpGsrd+oYhY6xKz0tCpwz5THjGNs0rE=";
   };
 
   pythonRelaxDeps = [
