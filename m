From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: 3.3.2 -> 3.3.3
Date: Wed, 21 Oct 2026 23:24:56 +0000
Message-ID: <577108.patch.a4d7f1aec740@nixpkgs.nixlore.dev>
In-Reply-To: <577108@nixpkgs.nixlore.dev>
References: <577108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577108/commits/a4d7f1aec740c3d6a56df2bc5771d04fdbeb674e
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/paperless-ngx/paperless-ngx/compare/v3.3.2...v3.3.3
* changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.3.3
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 15149756893b..749c6905131f 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -59,14 +59,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.3.2";
+  version = "3.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-523WG24e9qhBTdIl327HE/o8e0TwE+HEbHkWPxRZwgI=";
+    hash = "sha256-37zj/weLWoixP2l/Vrt0sqdEfqymeIucOMEaJPoVal8=";
   };
 
   postPatch = ''
