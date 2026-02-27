From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.human-readable: 2.0.0 -> 2.0.1
Date: Fri, 27 Feb 2026 06:17:25 +0000
Message-ID: <494607.patch.895d16565bfb@nixpkgs.nixlore.dev>
In-Reply-To: <494607@nixpkgs.nixlore.dev>
References: <494607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494607/commits/895d16565bfb704ab1b08518369b510b784f9eab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/human-readable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/human-readable/default.nix b/pkgs/development/python-modules/human-readable/default.nix
index 9e0b2be29335..8ffc8fea7778 100644
--- a/pkgs/development/python-modules/human-readable/default.nix
+++ b/pkgs/development/python-modules/human-readable/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "human-readable";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchPypi {
     pname = "human_readable";
     inherit version;
-    hash = "sha256-VuuUReVgzPoGlZCK4uyLAIG4bUnroaCDO8CuD0TWxOk=";
+    hash = "sha256-7Iky53uBlvvQ+UQLI8gP+glk6nb/llg29gT0HuSLWU8=";
   };
 
   pyproject = true;
