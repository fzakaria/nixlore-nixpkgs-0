From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioindiallsky: 0.1.6 -> 0.1.7
Date: Fri, 23 Oct 2026 13:00:52 +0000
Message-ID: <577847.patch.6776a436dc48@nixpkgs.nixlore.dev>
In-Reply-To: <577847@nixpkgs.nixlore.dev>
References: <577847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577847/commits/6776a436dc48231d4f26062d15820cc8fe9f89f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioindiallsky/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioindiallsky/default.nix b/pkgs/development/python-modules/aioindiallsky/default.nix
index c3b5e1488a00..9daef0bd5642 100644
--- a/pkgs/development/python-modules/aioindiallsky/default.nix
+++ b/pkgs/development/python-modules/aioindiallsky/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioindiallsky";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TN-1";
     repo = "aioindiallsky";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-A7TRlQNeUC+bwXeAe8AaayV33rEBSil38oOQOyMKtW8=";
+    hash = "sha256-bmib7Rimx9R/59DKed+H0l/9aeEQnP3vnuNJlqJjsZc=";
   };
 
   build-system = [ setuptools ];
