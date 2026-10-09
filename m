From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-aidot: 0.3.56 -> 0.3.59
Date: Fri, 09 Oct 2026 10:28:04 +0000
Message-ID: <572082.patch.b3ef389fc63a@nixpkgs.nixlore.dev>
In-Reply-To: <572082@nixpkgs.nixlore.dev>
References: <572082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572082/commits/b3ef389fc63a037b8a488468bdedc477050b9633
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-aidot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-aidot/default.nix b/pkgs/development/python-modules/python-aidot/default.nix
index 88c6ad833977..c116763a700a 100644
--- a/pkgs/development/python-modules/python-aidot/default.nix
+++ b/pkgs/development/python-modules/python-aidot/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-aidot";
-  version = "0.3.56";
+  version = "0.3.59";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AiDot-Development-Team";
     repo = "python-AiDot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6C1+uuTVq/0xsIse6d3+tm6H84PGFIUYvgYffU8XUQs=";
+    hash = "sha256-aikO6OzbA4Dfa71c72vChpIzZrqW6nAhkKURQA6JZ8U=";
   };
 
   build-system = [ setuptools ];
