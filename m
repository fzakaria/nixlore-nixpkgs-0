From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flufl-bounce: 5.0.1 -> 6.0.0
Date: Sat, 10 Oct 2026 22:15:47 +0000
Message-ID: <572623.patch.65d71124f6af@nixpkgs.nixlore.dev>
In-Reply-To: <572623@nixpkgs.nixlore.dev>
References: <572623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572623/commits/65d71124f6af279856e0b084168a81cde8e50c1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flufl/bounce.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flufl/bounce.nix b/pkgs/development/python-modules/flufl/bounce.nix
index 1b8c36884f69..601941b4f3c7 100644
--- a/pkgs/development/python-modules/flufl/bounce.nix
+++ b/pkgs/development/python-modules/flufl/bounce.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flufl-bounce";
-  version = "5.0.1";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "flufl";
     repo = "flufl.bounce";
     tag = finalAttrs.version;
-    hash = "sha256-NWDh8vqHCAjhQYyOUkURuFhDa2xdtEukppCBCjhxhfg=";
+    hash = "sha256-ZbIwl6cSXVYqHOpfCyKSud9EC3+V1wqV0i8aCHf67tA=";
   };
 
   build-system = [ hatchling ];
