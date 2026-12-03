From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggshield: 1.56.1 -> 1.57.0
Date: Thu, 03 Dec 2026 08:19:24 +0000
Message-ID: <596976.patch.58047794c72a@nixpkgs.nixlore.dev>
In-Reply-To: <596976@nixpkgs.nixlore.dev>
References: <596976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596976/commits/58047794c72ae31dd6e678a42ac66ce479856d83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GitGuardian/ggshield/blob/v1.57.0/CHANGELOG.md
---
 pkgs/by-name/gg/ggshield/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gg/ggshield/package.nix b/pkgs/by-name/gg/ggshield/package.nix
index fc32aa663aed..2225536fa789 100644
--- a/pkgs/by-name/gg/ggshield/package.nix
+++ b/pkgs/by-name/gg/ggshield/package.nix
@@ -8,19 +8,19 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ggshield";
-  version = "1.56.1";
+  version = "1.57.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "ggshield";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ytFRk86W34fhhJVgpbBF6Sbc6mTw0OmWjwBVpZIr6RQ=";
+    hash = "sha256-5fLgn2XnvwIlKskI0w/5yFWTDrE7cPwXBDxXjqrCY1I=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.32.0" "hatchling"
+      --replace-fail "hatchling==1.33.0" "hatchling"
   '';
 
   pythonRelaxDeps = true;
