From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.timy: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:46 +0000
Message-ID: <572961.patch.c74c8e5436f6@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/c74c8e5436f6016fd77345fcb5904657e33621d7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timy/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/timy/default.nix b/pkgs/development/python-modules/timy/default.nix
index 28eefb04070a..90284bc0eb7c 100644
--- a/pkgs/development/python-modules/timy/default.nix
+++ b/pkgs/development/python-modules/timy/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage {
   version = "0.4.2";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "ramonsaraiva";
     repo = "timy";
