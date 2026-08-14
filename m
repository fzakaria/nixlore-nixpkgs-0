From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] python3Packages.deebot-client: unpin cryptography
Date: Fri, 14 Aug 2026 19:53:20 +0000
Message-ID: <552745.patch.108f9aa7fc06@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/108f9aa7fc0635be0ac08e6dc987aaa764e17694
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deebot-client/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
index 8611b867da24..57924f82a955 100644
--- a/pkgs/development/python-modules/deebot-client/default.nix
+++ b/pkgs/development/python-modules/deebot-client/default.nix
@@ -50,6 +50,10 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [ xz ];
 
+  pythonRelaxDeps = [
+    "cryptography"
+  ];
+
   dependencies = [
     aiohttp
     aiomqtt
