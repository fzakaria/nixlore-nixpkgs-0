From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] python3Packages.pyrss2gen: fix homepage
Date: Fri, 25 Sep 2026 22:02:31 +0000
Message-ID: <566979.patch.5f68192fde4c@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/5f68192fde4c7ffd542ee886524c964387359461
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrss2gen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyrss2gen/default.nix b/pkgs/development/python-modules/pyrss2gen/default.nix
index 0f525c4fef79..c3efd81888b0 100644
--- a/pkgs/development/python-modules/pyrss2gen/default.nix
+++ b/pkgs/development/python-modules/pyrss2gen/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    homepage = "http://www.dalkescientific.om/Python/PyRSS2Gen.html";
+    homepage = "http://dalkescientific.com/Python/PyRSS2Gen.html";
     description = "Library for generating RSS 2.0 feeds";
     license = lib.licenses.bsd2;
     maintainers = [ ];
