From: =?utf-8?q?Micka=C3=ABl_V=C3=A9ril?= <mika.veril@wanadoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyscf: support aarch64-linux
Date: Mon, 17 Aug 2026 16:17:25 +0000
Message-ID: <553667.patch.fb52d1c5a0cc@nixpkgs.nixlore.dev>
In-Reply-To: <553667@nixpkgs.nixlore.dev>
References: <553667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553667/commits/fb52d1c5a0ccd0b0a226ea5de78eb4d0704ee545
X-GitHub-Login: mveril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index ddf32de381ed..bb11c225349b 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -132,6 +132,7 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
       "aarch64-darwin"
     ];
     maintainers = [ lib.maintainers.sheepforce ];
