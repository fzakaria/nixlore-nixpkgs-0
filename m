From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drawsvg: 2.4.0 -> 2.4.2
Date: Wed, 19 Aug 2026 08:11:15 +0000
Message-ID: <554219.patch.81190b9abfe3@nixpkgs.nixlore.dev>
In-Reply-To: <554219@nixpkgs.nixlore.dev>
References: <554219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554219/commits/81190b9abfe307c83b9cf1268f76a08c51d1c2dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drawsvg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drawsvg/default.nix b/pkgs/development/python-modules/drawsvg/default.nix
index cb8f1d7a4adc..2e5044ef480e 100644
--- a/pkgs/development/python-modules/drawsvg/default.nix
+++ b/pkgs/development/python-modules/drawsvg/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "drawsvg";
-  version = "2.4.0";
+  version = "2.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cduck";
     repo = "drawsvg";
     tag = finalAttrs.version;
-    hash = "sha256-JC7u6bEB7RCJVLeYnNqACmddLI5F5PyaaBxaAZ+N/5s=";
+    hash = "sha256-njRISJug6EyyN7IEunjLT81n2a7VJKlD96NFbN5oIoQ=";
   };
 
   build-system = [ setuptools ];
