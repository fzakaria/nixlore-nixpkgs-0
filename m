From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poezio: replace deprecated builtin pipes with standard-pipes
Date: Sat, 21 Feb 2026 20:48:47 +0000
Message-ID: <492863.patch.efba4c79c5e1@nixpkgs.nixlore.dev>
In-Reply-To: <492863@nixpkgs.nixlore.dev>
References: <492863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492863/commits/efba4c79c5e1f00dd06d0be2af4966c3fc9fd36b
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poezio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
index 1c649bcaeed4..00cbc58654c5 100644
--- a/pkgs/by-name/po/poezio/package.nix
+++ b/pkgs/by-name/po/poezio/package.nix
@@ -31,6 +31,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pyinotify
     setuptools
     slixmpp
+    standard-pipes
     typing-extensions
   ];
 
