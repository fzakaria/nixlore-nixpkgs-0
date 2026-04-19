From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3.pkgs.rich-tables: remove ? null from rgbxy argument
Date: Sun, 19 Apr 2026 12:36:11 +0000
Message-ID: <511378.patch.5374caf52296@nixpkgs.nixlore.dev>
In-Reply-To: <511378@nixpkgs.nixlore.dev>
References: <511378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511378/commits/5374caf52296135d668a80bb3b9fc1eb0cf0cdf5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rich-tables/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
index 78544f2c8643..ede213a60940 100644
--- a/pkgs/development/python-modules/rich-tables/default.nix
+++ b/pkgs/development/python-modules/rich-tables/default.nix
@@ -16,7 +16,7 @@
   typing-extensions,
 
   # passthru
-  rgbxy ? null,
+  rgbxy,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "rich-tables";
