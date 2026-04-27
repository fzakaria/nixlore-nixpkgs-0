From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rtf-tokenize: add ShamrockLee to maintainers
Date: Mon, 27 Apr 2026 00:47:49 +0000
Message-ID: <513831.patch.9f8c43c82986@nixpkgs.nixlore.dev>
In-Reply-To: <513831@nixpkgs.nixlore.dev>
References: <513831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513831/commits/9f8c43c82986b720a2b78550b95e99d019347161
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtf-tokenize/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rtf-tokenize/default.nix b/pkgs/development/python-modules/rtf-tokenize/default.nix
index 4cca3d328a2c..0f54f2775e6d 100644
--- a/pkgs/development/python-modules/rtf-tokenize/default.nix
+++ b/pkgs/development/python-modules/rtf-tokenize/default.nix
@@ -46,6 +46,9 @@ buildPythonPackage (finalAttrs: {
     description = "Simple RTF tokenizer package for Python";
     homepage = "https://github.com/openstenoproject/rtf_tokenize";
     license = lib.licenses.gpl2Plus; # https://github.com/openstenoproject/rtf_tokenize/issues/1
-    maintainers = with lib.maintainers; [ pandapip1 ];
+    maintainers = with lib.maintainers; [
+      pandapip1
+      ShamrockLee
+    ];
   };
 })
