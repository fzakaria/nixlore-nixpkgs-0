From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioflo: 2026.09.3 -> 2026.09.4
Date: Wed, 30 Sep 2026 13:03:34 +0000
Message-ID: <568657.patch.d15b3f696c8b@nixpkgs.nixlore.dev>
In-Reply-To: <568657@nixpkgs.nixlore.dev>
References: <568657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568657/commits/d15b3f696c8b1f09c98299963e801c2f65f0d4a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioflo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioflo/default.nix b/pkgs/development/python-modules/aioflo/default.nix
index c143a921b017..0f8b9978e8c3 100644
--- a/pkgs/development/python-modules/aioflo/default.nix
+++ b/pkgs/development/python-modules/aioflo/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioflo";
-  version = "2026.09.3";
+  version = "2026.09.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "aioflo";
     tag = finalAttrs.version;
-    hash = "sha256-VZ0kHqv+SAZ5JfXJRN6kFFYl2V5ahJJCDdf1kdzIj/Q=";
+    hash = "sha256-tyNZcQIr50rXMZiBZSWKRqvro7xW6wlqmCd61mXDLu4=";
   };
 
   build-system = [ poetry-core ];
