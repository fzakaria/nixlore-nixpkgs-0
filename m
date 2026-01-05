From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.timetagger: 26.1.1 -> 26.1.3
Date: Mon, 05 Jan 2026 06:00:30 +0000
Message-ID: <477048.patch.66b5aac13d51@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048/commits/66b5aac13d51635dd83f104b5b6f8bbd7c3ecd49
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timetagger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index fd7c2873754c..5c6e5cc94480 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "timetagger";
-  version = "26.1.1";
+  version = "26.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = "timetagger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BGu+L3bUBGYj18D4qUemUMEs2tk0wLu8DvO9h/7FiJo=";
+    hash = "sha256-X82Ai6E844deRGs6KcJATEid3X6IlDq4+LCEU4lc4hM=";
   };
 
   build-system = [ setuptools ];
