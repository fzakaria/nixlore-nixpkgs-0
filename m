From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] python3Packages.lazr-restfulclient: update homepage, remove changelog
Date: Sun, 03 May 2026 19:00:18 +0000
Message-ID: <516195.patch.13ef7cb44add@nixpkgs.nixlore.dev>
In-Reply-To: <516195@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195/commits/13ef7cb44addff454e3ce80fd48cce6c7222dafb
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pypi page is more verbose and also contains the changelog itself. The
original git/bazaar repo is (at the moment of committing) unviewable.
---
 pkgs/development/python-modules/lazr-restfulclient/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazr-restfulclient/default.nix b/pkgs/development/python-modules/lazr-restfulclient/default.nix
index cd0b2508a4b5..e289ef57e847 100644
--- a/pkgs/development/python-modules/lazr-restfulclient/default.nix
+++ b/pkgs/development/python-modules/lazr-restfulclient/default.nix
@@ -51,8 +51,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Programmable client library that takes advantage of the commonalities among";
-    homepage = "https://launchpad.net/lazr.restfulclient";
-    changelog = "https://git.launchpad.net/lazr.restfulclient/tree/NEWS.rst?h=${version}";
+    homepage = "https://pypi.org/project/lazr.restfulclient";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
   };
