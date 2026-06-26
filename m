From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.xstatic-jquery-file-upload: unbreak meta.homepage
Date: Fri, 26 Jun 2026 12:56:41 +0000
Message-ID: <535639.patch.41b27c4169b3@nixpkgs.nixlore.dev>
In-Reply-To: <535639@nixpkgs.nixlore.dev>
References: <535639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535639/commits/41b27c4169b381ee5ab5b38a3bb9579b24688a15
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xstatic-jquery-file-upload/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix b/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
index bb81bf3d75c0..467cf4247db4 100644
--- a/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
+++ b/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "xstatic.pkg.jquery_file_upload" ];
 
   meta = {
-    homepage = "https://plugins.jquery.com/project/jQuery-File-Upload";
+    homepage = "https://github.com/blueimp/jQuery-File-Upload";
     description = "jquery-file-upload packaged static files for python";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ makefu ];
