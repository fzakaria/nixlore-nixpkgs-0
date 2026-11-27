From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apkid: 3.1.0 -> 3.2.0
Date: Fri, 27 Nov 2026 10:47:16 +0000
Message-ID: <594057.patch.a856aca1ba42@nixpkgs.nixlore.dev>
In-Reply-To: <594057@nixpkgs.nixlore.dev>
References: <594057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594057/commits/a856aca1ba4232cc6d3163de96fd349d071d2854
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apkid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apkid/package.nix b/pkgs/by-name/ap/apkid/package.nix
index db52137908a9..84286ece810a 100644
--- a/pkgs/by-name/ap/apkid/package.nix
+++ b/pkgs/by-name/ap/apkid/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "apkid";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rednaga";
     repo = "APKiD";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sX9HQUW+oB7vmlz3I0I/NwqOVGqR8j1WZXtDCISMkxY=";
+    hash = "sha256-Xh/P39tqz0Huj+qy5iMMMtVFkHhXOU9+yELueIxm2ns=";
   };
 
   postPatch = ''
