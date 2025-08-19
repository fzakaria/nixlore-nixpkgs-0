From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qogir-theme: 2024-05-22 -> 2025-08-17
Date: Tue, 19 Aug 2025 11:56:09 +0000
Message-ID: <434969.patch.366abee4ca45@nixpkgs.nixlore.dev>
In-Reply-To: <434969@nixpkgs.nixlore.dev>
References: <434969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434969/commits/366abee4ca45c447b8350045e4b8b27e70128de4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vinceliuice/qogir-theme/compare/2024-05-22...2025-08-17
---
 pkgs/by-name/qo/qogir-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qogir-theme/package.nix b/pkgs/by-name/qo/qogir-theme/package.nix
index 9375c20371cb..0e0c2c471735 100644
--- a/pkgs/by-name/qo/qogir-theme/package.nix
+++ b/pkgs/by-name/qo/qogir-theme/package.nix
@@ -32,13 +32,13 @@ lib.checkListOfEnum "${pname}: theme variants" [ "default" "manjaro" "ubuntu" "a
   stdenv.mkDerivation
   rec {
     inherit pname;
-    version = "2024-05-22";
+    version = "2025-08-17";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = "qogir-theme";
       rev = version;
-      sha256 = "Q9DWBzaLZjwXsYRa/oDIrccypO3TCbSRXTkbXWRmm70=";
+      hash = "sha256-LS1BE2jR08/JW2+rixYhTmctAfK2yZVWIE4QnAX9PDQ=";
     };
 
     nativeBuildInputs = [
