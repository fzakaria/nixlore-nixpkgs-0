From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bbot: add websockets to pythonRelaxDeps
Date: Sun, 08 Mar 2026 19:59:57 +0000
Message-ID: <498006.patch.c665740dbb59@nixpkgs.nixlore.dev>
In-Reply-To: <498006@nixpkgs.nixlore.dev>
References: <498006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498006/commits/c665740dbb59b94a6f44aaf6124dddb9266ae9f9
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bb/bbot/package.nix b/pkgs/by-name/bb/bbot/package.nix
index 2a0366f2dff6..e50168586d4b 100644
--- a/pkgs/by-name/bb/bbot/package.nix
+++ b/pkgs/by-name/bb/bbot/package.nix
@@ -19,6 +19,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "radixtarget"
     "regex"
     "tabulate"
+    "websockets"
   ];
 
   build-system = with python3.pkgs; [
