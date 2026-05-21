From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uiprotect: 10.4.1 -> 10.5.0
Date: Thu, 21 May 2026 06:53:21 +0000
Message-ID: <522501.patch.0d0a00ee3c71@nixpkgs.nixlore.dev>
In-Reply-To: <522501@nixpkgs.nixlore.dev>
References: <522501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522501/commits/0d0a00ee3c716e1aae9f3f8e42556d5420abd2dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 76410087c29f..5db13342810e 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uiprotect";
-  version = "10.4.1";
+  version = "10.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J9SVsExFQMxUQSONsB6G8rb0nIu3sNKtHmiMdy6jpqk=";
+    hash = "sha256-JbIMa98Q7ZmyZHGXslH35aU5xbvBqgfpfDAAsQZJ63A=";
   };
 
   build-system = [ poetry-core ];
