From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] gnome-secrets: 14.0 -> 14.2
Date: Sat, 07 Nov 2026 15:11:35 +0000
Message-ID: <584533.patch.0e01d192bd12@nixpkgs.nixlore.dev>
In-Reply-To: <584533@nixpkgs.nixlore.dev>
References: <584533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584533/commits/0e01d192bd12fc424e110f84506cf825f0ad0af4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/secrets/-/raw/14.2/CHANGELOG.md

diff: https://gitlab.gnome.org/World/secrets/-/compare/14.0...14.2
---
 pkgs/by-name/gn/gnome-secrets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-secrets/package.nix b/pkgs/by-name/gn/gnome-secrets/package.nix
index fa3fa36e88fb..5e4f596a45f9 100644
--- a/pkgs/by-name/gn/gnome-secrets/package.nix
+++ b/pkgs/by-name/gn/gnome-secrets/package.nix
@@ -23,7 +23,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gnome-secrets";
-  version = "14.0";
+  version = "14.2";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "secrets";
     tag = finalAttrs.version;
-    hash = "sha256-ug7PhXNIaNK0Nzs6VAcbAvJGuJojk+RUr5BjCMQZWnA=";
+    hash = "sha256-l0vmNniQVIXO2GDjbIyspQ1EWT0uD7eDoiNdDtvQrIc=";
   };
 
   postPatch = ''
