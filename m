From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/53] calendar-cli: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:24 +0000
Message-ID: <514908.patch.77dc7f1d46c1@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/77dc7f1d46c1d836341b41a9341f39573bb357a8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calendar-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
index e160cfef0863..78399f5cfd44 100644
--- a/pkgs/by-name/ca/calendar-cli/package.nix
+++ b/pkgs/by-name/ca/calendar-cli/package.nix
@@ -16,9 +16,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "tobixen";
+    owner = "pycalendar";
     repo = "calendar-cli";
-    # https://github.com/tobixen/calendar-cli/pull/113#issuecomment-3977892432
+    # https://github.com/pycalendar/calendar-cli/pull/113#issuecomment-3977892432
     tag = "v0.15.0";
     hash = "sha256-P6ClvX6C5VargAvudgSvBwObIUouTRg7SQ62KxhcKiE=";
   };
@@ -74,9 +74,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/tobixen/calendar-cli/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/pycalendar/calendar-cli/releases/tag/${finalAttrs.src.tag}";
     description = "Simple command-line CalDav client";
-    homepage = "https://github.com/tobixen/calendar-cli";
+    homepage = "https://github.com/pycalendar/calendar-cli";
     license = lib.licenses.gpl3Plus;
     mainProgram = "calendar-cli";
     maintainers = with lib.maintainers; [ dotlambda ];
