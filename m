From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.dbgpu: fix description
Date: Thu, 04 Jun 2026 00:50:17 +0000
Message-ID: <527806.patch.9ea421e79625@nixpkgs.nixlore.dev>
In-Reply-To: <527806@nixpkgs.nixlore.dev>
References: <527806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527806/commits/9ea421e79625c45fe195836ce671126065acdcdd
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbgpu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbgpu/default.nix b/pkgs/development/python-modules/dbgpu/default.nix
index ee31a2e407a3..808295363c0d 100644
--- a/pkgs/development/python-modules/dbgpu/default.nix
+++ b/pkgs/development/python-modules/dbgpu/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "dbgpu" ];
 
   meta = {
-    description = "A small, easy-to-use open source database of over 2000 GPUs with architecture, manufacturing, API support and performance details";
+    description = "Small, easy-to-use open source database of over 2000 GPUs with architecture, manufacturing, API support and performance details";
     homepage = "https://github.com/painebenjamin/dbgpu";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jaredmontoya ];
