From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.argostranslate: add Stebalien as a co-maintainer
Date: Tue, 17 Feb 2026 19:13:21 +0000
Message-ID: <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472/commits/de5dec98665a7c6e92a94a31e29c5623b3dfe675
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/argostranslate/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
index ad0f7c4d848e..0edd7661d687 100644
--- a/pkgs/development/python-modules/argostranslate/default.nix
+++ b/pkgs/development/python-modules/argostranslate/default.nix
@@ -67,6 +67,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://www.argosopentech.com";
     changelog = "https://github.com/argosopentech/argos-translate/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ misuzu ];
+    maintainers = with lib.maintainers; [
+      misuzu
+      Stebalien
+    ];
   };
 })
