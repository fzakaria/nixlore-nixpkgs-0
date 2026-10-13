From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.niquests: update optional-dependencies
Date: Tue, 13 Oct 2026 16:59:38 +0000
Message-ID: <573688.patch.5b7660691e48@nixpkgs.nixlore.dev>
In-Reply-To: <573688@nixpkgs.nixlore.dev>
References: <573688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573688/commits/5b7660691e48cd4b38fbe008730c206b18c740bd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niquests/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
index 4441134efca1..69622be40494 100644
--- a/pkgs/development/python-modules/niquests/default.nix
+++ b/pkgs/development/python-modules/niquests/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage (finalAttrs: {
       brotli
       socks
       ws
+      ws-fast
       zstd
       ;
     full = [
