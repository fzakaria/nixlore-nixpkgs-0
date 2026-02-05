From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] s3ql: 6.3.0 -> 6.4.0
Date: Thu, 05 Feb 2026 16:52:10 +0000
Message-ID: <487343.patch.905e3af1c078@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/905e3af1c078261cf86029ced73e3864686f8b28
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s3/s3ql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s3/s3ql/package.nix b/pkgs/by-name/s3/s3ql/package.nix
index 2a267ff1429e..adb2c57dc9d2 100644
--- a/pkgs/by-name/s3/s3ql/package.nix
+++ b/pkgs/by-name/s3/s3ql/package.nix
@@ -34,14 +34,14 @@ in
 
 buildPythonApplication (finalAttrs: {
   pname = "s3ql";
-  version = "6.3.0";
+  version = "6.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "s3ql";
     repo = "s3ql";
     tag = "s3ql-${finalAttrs.version}";
-    hash = "sha256-YPp/QN5oYyTzYLfb7KJGsvEF7wTt94XwuYCjCOF3cos=";
+    hash = "sha256-EMeXoEu9dmL3Fb9r/Lj5Lg2/DWZJLQDfO98WMK/DLR4=";
   };
 
   build-system = [
