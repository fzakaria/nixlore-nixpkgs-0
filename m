From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.virtualenv: fix homepage
Date: Sun, 20 Sep 2026 03:08:57 +0000
Message-ID: <565116.patch.4f279f585c31@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/4f279f585c31716d42bd68a83f356be12b0aa2e6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virtualenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index ffdd174c3b66..fb5d18fd3b94 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -74,7 +74,7 @@ buildPythonPackage rec {
   meta = {
     description = "Tool to create isolated Python environments";
     mainProgram = "virtualenv";
-    homepage = "http://www.virtualenv.org";
+    homepage = "https://virtualenv.pypa.io/en/latest/";
     changelog = "https://github.com/pypa/virtualenv/blob/${version}/docs/changelog.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
