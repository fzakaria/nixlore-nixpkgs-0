From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] python3Packages.autobahn: fix homepage
Date: Fri, 25 Sep 2026 22:02:38 +0000
Message-ID: <566979.patch.9b5b354d09df@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/9b5b354d09dfc640525e35034158ecd8aac90aa5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autobahn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
index c0c31b346e2e..5b02ba077ad1 100644
--- a/pkgs/development/python-modules/autobahn/default.nix
+++ b/pkgs/development/python-modules/autobahn/default.nix
@@ -142,7 +142,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "WebSocket and WAMP in Python for Twisted and asyncio";
-    homepage = "https://crossbar.io/autobahn";
+    homepage = "https://autobahn.readthedocs.io";
     downloadPage = "https://github.com/crossbario/autobahn-python";
     changelog = "https://github.com/crossbario/autobahn-python/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     license = lib.licenses.mit;
