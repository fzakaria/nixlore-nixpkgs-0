From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.mail-parser: move LC_ALL into env for structuredAttrs
Date: Sat, 28 Feb 2026 12:52:16 +0000
Message-ID: <495189.patch.82b6463b27e9@nixpkgs.nixlore.dev>
In-Reply-To: <495189@nixpkgs.nixlore.dev>
References: <495189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495189/commits/82b6463b27e9443bec27a736d0129c22029a1487
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mail-parser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
index 5f31ca8d35c5..c56abff52667 100644
--- a/pkgs/development/python-modules/mail-parser/default.nix
+++ b/pkgs/development/python-modules/mail-parser/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-wwLUD/k26utugK/Yx9eXYEdSOvrk0Cy6RkXGDnzZ+fE=";
   };
 
-  LC_ALL = "en_US.utf-8";
+  env.LC_ALL = "en_US.utf-8";
 
   nativeBuildInputs = [ glibcLocales ];
 
