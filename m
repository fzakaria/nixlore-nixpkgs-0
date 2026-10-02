From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-telegram-bot: update changelog entry
Date: Fri, 02 Oct 2026 08:42:36 +0000
Message-ID: <569373.patch.6f6df4be3826@nixpkgs.nixlore.dev>
In-Reply-To: <569373@nixpkgs.nixlore.dev>
References: <569373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569373/commits/6f6df4be3826644fdcae141029135a8e7cbe5dff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-telegram-bot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index c37249128626..b21d73116ca7 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -133,7 +133,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to interface with the Telegram Bot API";
     homepage = "https://python-telegram-bot.org";
-    changelog = "https://github.com/python-telegram-bot/python-telegram-bot/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/python-telegram-bot/python-telegram-bot/releases/tag/${src.tag}";
     license =
       with lib.licenses;
       OR [
