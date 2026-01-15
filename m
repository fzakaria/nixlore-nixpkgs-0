From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] python3Packages.aiohttp-sse-client: Remove kranzes from maintainers
Date: Thu, 15 Jan 2026 09:09:24 +0000
Message-ID: <480301.patch.cf0a273112f5@nixpkgs.nixlore.dev>
In-Reply-To: <480301@nixpkgs.nixlore.dev>
References: <480301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480301/commits/cf0a273112f51d3f0c69deb4b7a7a9a4328d4a1a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-sse-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiohttp-sse-client/default.nix b/pkgs/development/python-modules/aiohttp-sse-client/default.nix
index 9692f7bfc2ca..cb07e73ca491 100644
--- a/pkgs/development/python-modules/aiohttp-sse-client/default.nix
+++ b/pkgs/development/python-modules/aiohttp-sse-client/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage rec {
     description = "Server-Sent Event python client base on aiohttp";
     homepage = "https://pypi.org/project/aiohttp-sse-client/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kranzes ];
+    maintainers = [ ];
   };
 }
