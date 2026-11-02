From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.simplesqlite: relax typepy deps
Date: Mon, 02 Nov 2026 22:07:01 +0000
Message-ID: <582430.patch.d189b7d44778@nixpkgs.nixlore.dev>
In-Reply-To: <582430@nixpkgs.nixlore.dev>
References: <582430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582430/commits/d189b7d44778f455e446c053f24f7481b2cca1e0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplesqlite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/simplesqlite/default.nix b/pkgs/development/python-modules/simplesqlite/default.nix
index e82bf5233416..7a745690d800 100644
--- a/pkgs/development/python-modules/simplesqlite/default.nix
+++ b/pkgs/development/python-modules/simplesqlite/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "typepy" ];
+
   dependencies = [
     dataproperty
     mbstrdecoder
