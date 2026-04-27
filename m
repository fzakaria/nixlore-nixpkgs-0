From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diofant: remove myself from maintainers
Date: Mon, 27 Apr 2026 20:26:11 +0000
Message-ID: <514180.patch.d41ee37af38a@nixpkgs.nixlore.dev>
In-Reply-To: <514180@nixpkgs.nixlore.dev>
References: <514180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514180/commits/d41ee37af38aa145eb9a7fb8858e489746914d73
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diofant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
index fe21de1b240a..d2845bb7a70a 100644
--- a/pkgs/development/python-modules/diofant/default.nix
+++ b/pkgs/development/python-modules/diofant/default.nix
@@ -82,6 +82,6 @@ buildPythonPackage rec {
     description = "Python CAS library";
     homepage = "https://github.com/diofant/diofant";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ suhr ];
+    maintainers = [ ];
   };
 }
