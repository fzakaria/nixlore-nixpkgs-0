From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] gnome-secrets: 13.0.1 -> 14.0
Date: Thu, 01 Oct 2026 19:46:43 +0000
Message-ID: <569148.patch.78722ddb25f2@nixpkgs.nixlore.dev>
In-Reply-To: <569148@nixpkgs.nixlore.dev>
References: <569148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569148/commits/78722ddb25f2a66cdba671477b56d1f49d5e8f4e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/secrets/-/blob/14.0/CHANGELOG.md

diff: https://gitlab.gnome.org/World/secrets/-/compare/13.0.1...14.0
---
 pkgs/by-name/gn/gnome-secrets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-secrets/package.nix b/pkgs/by-name/gn/gnome-secrets/package.nix
index 3e274dd0dda7..db92100f50a2 100644
--- a/pkgs/by-name/gn/gnome-secrets/package.nix
+++ b/pkgs/by-name/gn/gnome-secrets/package.nix
@@ -23,7 +23,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gnome-secrets";
-  version = "13.0.1";
+  version = "14.0";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "secrets";
     tag = finalAttrs.version;
-    hash = "sha256-xv1pKir+M2J4LPYTYEApRVsQEbnQUUhbKxf166YSTII=";
+    hash = "sha256-ug7PhXNIaNK0Nzs6VAcbAvJGuJojk+RUr5BjCMQZWnA=";
   };
 
   postPatch = ''
