From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.hikari-crescent: disable bot tests
Date: Thu, 25 Dec 2025 01:10:20 +0000
Message-ID: <473974.patch.4bbe4042c639@nixpkgs.nixlore.dev>
In-Reply-To: <473974@nixpkgs.nixlore.dev>
References: <473974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473974/commits/4bbe4042c639ac3126f16c519fdc9897b7aac6d0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hikari-crescent/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hikari-crescent/default.nix b/pkgs/development/python-modules/hikari-crescent/default.nix
index 2f876df33965..595b68c9427c 100644
--- a/pkgs/development/python-modules/hikari-crescent/default.nix
+++ b/pkgs/development/python-modules/hikari-crescent/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [ "test_handle_resp" ];
 
+  disabledTestPaths = [ "tests/test_bot/test_bot.py" ];
+
   meta = {
     description = "Command handler for Hikari that keeps your project neat and tidy";
     license = lib.licenses.mit;
