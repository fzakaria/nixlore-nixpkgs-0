From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xstatic-jquery-file-upload: fix build
Date: Thu, 29 Oct 2026 01:35:31 +0000
Message-ID: <580340.patch.94c82f582c1e@nixpkgs.nixlore.dev>
In-Reply-To: <580340@nixpkgs.nixlore.dev>
References: <580340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580340/commits/94c82f582c1ecbe5211686c96795542da0d3f179
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous pname results in 404s for 1.32.0.1 on download attempts (but
not earlier versions)
---
 .../python-modules/xstatic-jquery-file-upload/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix b/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
index 48e76531d3c5..1556148a327c 100644
--- a/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
+++ b/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchPypi {
-    pname = "XStatic-jQuery-File-Upload";
+    pname = "xstatic_jquery_file_upload";
     inherit (finalAttrs) version;
     hash = "sha256-3p/FoprrGViy9x9iao7ooZ/YELl8AtEOnEis0rFyoEc=";
   };
