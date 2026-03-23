From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.disnake: fix build
Date: Mon, 23 Mar 2026 05:58:19 +0000
Message-ID: <502421.patch.a19c7fcef4f6@nixpkgs.nixlore.dev>
In-Reply-To: <502421@nixpkgs.nixlore.dev>
References: <502421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502421/commits/a19c7fcef4f670628f266b7c32cfaca4b4f727d1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/disnake/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix
index f791f5e9ff08..8d55945b97c8 100644
--- a/pkgs/development/python-modules/disnake/default.nix
+++ b/pkgs/development/python-modules/disnake/default.nix
@@ -4,6 +4,7 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  typing-extensions,
   libopus,
   pynacl,
   withVoice ? true,
@@ -26,6 +27,7 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
+    typing-extensions
   ]
   ++ lib.optionals withVoice [
     libopus
