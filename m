From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.sentry_flutter: update
Date: Tue, 19 Aug 2025 03:19:41 +0000
Message-ID: <434894.patch.d48c12373d1a@nixpkgs.nixlore.dev>
In-Reply-To: <434894@nixpkgs.nixlore.dev>
References: <434894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434894/commits/d48c12373d1a1c4198f5a350c80e0a08e7d7bd24
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/sentry_flutter/default.nix  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/sentry_flutter/default.nix b/pkgs/development/compilers/dart/package-source-builders/sentry_flutter/default.nix
index 11a2f3c6ad6b..5e3c2de4057f 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sentry_flutter/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sentry_flutter/default.nix
@@ -10,8 +10,9 @@ let
   sentry-native = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-native";
-    tag = "0.8.4";
-    hash = "sha256-0NLxu+aelp36m3ocPhyYz3LDeq310fkyu8WSpZML3Pc=";
+    tag = "0.9.1";
+    fetchSubmodules = true;
+    hash = "sha256-1jyJGiIrX0TsRDzAeg3IuE1Vf5STAaG8JVxdbmPMXGQ=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
