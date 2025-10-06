From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitmproxy: fix build error by relaxing pyperclip
Date: Mon, 06 Oct 2025 10:03:50 +0000
Message-ID: <449079.patch.3505c41ba5ba@nixpkgs.nixlore.dev>
In-Reply-To: <449079@nixpkgs.nixlore.dev>
References: <449079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449079/commits/3505c41ba5baed4c99295dcf893485430ca02957
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix https://github.com/NixOS/nixpkgs/issues/449067

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/mitmproxy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 79ebd184290e..b3cf3b85849b 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -55,6 +55,7 @@ buildPythonPackage rec {
     "kaitaistruct"
     "passlib"
     "pyopenssl"
+    "pyperclip"
     "tornado"
     "typing-extensions"
     "urwid"
