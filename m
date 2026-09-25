From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/35] python3Packages.faker: fix homepage
Date: Fri, 25 Sep 2026 22:02:41 +0000
Message-ID: <566979.patch.d7747a47c89c@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/d7747a47c89c5c7af6e4395f0341fe02e630d237
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/faker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
index a1b4270087bd..afb5dee4c3c8 100644
--- a/pkgs/development/python-modules/faker/default.nix
+++ b/pkgs/development/python-modules/faker/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for generating fake user data";
     mainProgram = "faker";
-    homepage = "http://faker.rtfd.org";
+    homepage = "https://faker.readthedocs.io";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
