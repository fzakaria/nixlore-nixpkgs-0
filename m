From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxwidgets_3_2: 3.2.11 -> 3.2.12
Date: Sat, 07 Nov 2026 22:42:57 +0000
Message-ID: <584727.patch.50dc9a04c6d6@nixpkgs.nixlore.dev>
In-Reply-To: <584727@nixpkgs.nixlore.dev>
References: <584727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584727/commits/50dc9a04c6d6e7be6695d6a066059ac20b08015b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 601da6f423e869f1eb7502b5cbc7f0722637c452)
---
 pkgs/by-name/wx/wxwidgets_3_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wx/wxwidgets_3_2/package.nix b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
index 0b1edf024fd9..f2dc04d136ba 100644
--- a/pkgs/by-name/wx/wxwidgets_3_2/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
@@ -47,13 +47,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wxwidgets";
-  version = "3.2.11";
+  version = "3.2.12";
 
   src = fetchFromGitHub {
     owner = "wxWidgets";
     repo = "wxWidgets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YaQrPJSlTpJKwjXLdRsGB04f7wKJCWfHjXWkB45qyEg=";
+    hash = "sha256-vBxFhzM0ZYV8KIEahhLVdOIRTohj9itG8iyLDAn6/NU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
