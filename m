From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keymap-drawer: add meta.changelog
Date: Thu, 31 Jul 2025 22:04:31 +0000
Message-ID: <429962.patch.e1d0da374b9b@nixpkgs.nixlore.dev>
In-Reply-To: <429962@nixpkgs.nixlore.dev>
References: <429962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429962/commits/e1d0da374b9b91372f4c2c2cef6d753be4d0bba7
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keymap-drawer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
index 0fe1961748d7..30d6188f0d78 100644
--- a/pkgs/development/python-modules/keymap-drawer/default.nix
+++ b/pkgs/development/python-modules/keymap-drawer/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage {
   meta = {
     description = "Module and CLI tool to help parse and draw keyboard layouts";
     homepage = "https://github.com/caksoylar/keymap-drawer";
+    changelog = "https://github.com/caksoylar/keymap-drawer/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       MattSturgeon
