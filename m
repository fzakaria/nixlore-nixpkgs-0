From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ariadne: 1.0.1 -> 1.1.0.dev1
Date: Thu, 14 May 2026 11:06:35 +0000
Message-ID: <520077.patch.73383a9e4c24@nixpkgs.nixlore.dev>
In-Reply-To: <520077@nixpkgs.nixlore.dev>
References: <520077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520077/commits/73383a9e4c24d233c2038447db8726caf3af8ba3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ariadne/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ariadne/default.nix b/pkgs/development/python-modules/ariadne/default.nix
index 6fff47cb42dd..d58ba11ef4ee 100644
--- a/pkgs/development/python-modules/ariadne/default.nix
+++ b/pkgs/development/python-modules/ariadne/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ariadne";
-  version = "1.0.1";
+  version = "1.1.0.dev1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mirumee";
     repo = "ariadne";
     tag = finalAttrs.version;
-    hash = "sha256-V5/4kLdb3Apnnq91HQ3eApl1R2+pqeWhWi5Y0ULqJrI=";
+    hash = "sha256-EtT9HxuaCYO/JDcCnxBjkoy768ZUQjsYLnpa9zq/1vk=";
   };
 
   build-system = [ hatchling ];
