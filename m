From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fireworks-ai: 1.2.36 -> 1.2.40
Date: Tue, 01 Dec 2026 21:56:05 +0000
Message-ID: <596300.patch.d9c1bfd933a0@nixpkgs.nixlore.dev>
In-Reply-To: <596300@nixpkgs.nixlore.dev>
References: <596300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596300/commits/d9c1bfd933a0fbebd5784189c845b15c9445a725
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index 002e33e63d6c..4138e2862d1e 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fireworks-ai";
-  version = "1.2.36";
+  version = "1.2.40";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fw-ai-external";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VzrPCFZHTuNvyigok1LyJWMOQ0W5HIO9BrUEytDfZ18=";
+    hash = "sha256-wuO8TuKmohJ+esmp1VxaCaL/6S3Nj+X6Y5wL3GkyJAo=";
   };
 
   postPatch = ''
