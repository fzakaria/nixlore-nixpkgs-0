From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novelwriter: 26.1.2 -> 26.2.2
Date: Mon, 07 Sep 2026 08:53:27 +0000
Message-ID: <560811.patch.f810d6242bcc@nixpkgs.nixlore.dev>
In-Reply-To: <560811@nixpkgs.nixlore.dev>
References: <560811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560811/commits/f810d6242bcc5ac47621783c7c16563161637e7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novelwriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
index ca2a7f7bcd7b..b43b071f50f2 100644
--- a/pkgs/by-name/no/novelwriter/package.nix
+++ b/pkgs/by-name/no/novelwriter/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "26.1.2";
+  version = "26.2.2";
 in
 python3.pkgs.buildPythonApplication {
   pname = "novelwriter";
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication {
     owner = "vkbo";
     repo = "novelWriter";
     tag = "v${version}";
-    hash = "sha256-nxItDobCQX3rnYzSkilFdW+A9P/2imJ8Pb+QZRy3Tng=";
+    hash = "sha256-WkV1Un3ktrVDANpwmW7PCwOHmVb5aePb7k4QkKAKRRg=";
   };
 
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
