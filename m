From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nbxmpp: update upstream repository
Date: Mon, 21 Sep 2026 10:32:51 +0000
Message-ID: <565492.patch.5da13e7a73d3@nixpkgs.nixlore.dev>
In-Reply-To: <565492@nixpkgs.nixlore.dev>
References: <565492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565492/commits/5da13e7a73d331e008907ecde4d6dba6f8802013
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbxmpp/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index ec60e05663e7..f3600eaf5e8e 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -20,7 +20,6 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitLab {
-    domain = "dev.gajim.org";
     owner = "gajim";
     repo = "python-nbxmpp";
     tag = finalAttrs.version;
@@ -49,8 +48,8 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "nbxmpp" ];
 
   meta = {
-    homepage = "https://dev.gajim.org/gajim/python-nbxmpp";
-    changelog = "https://dev.gajim.org/gajim/python-nbxmpp/-/blob/${finalAttrs.src.tag}/ChangeLog";
+    homepage = "https://gitlab.com/gajim/python-nbxmpp";
+    changelog = "https://gitlab.com/gajim/python-nbxmpp/-/blob/${finalAttrs.src.tag}/ChangeLog";
     description = "Non-blocking Jabber/XMPP module";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ haansn08 ];
