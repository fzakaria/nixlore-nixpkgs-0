From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/48] python3Packages.zope-event: enable structuredAttrs
Date: Mon, 27 Jul 2026 10:42:38 +0000
Message-ID: <546248.patch.7c94148c9497@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/7c94148c9497bfa9726110c386acdd2dd08f84ec
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zope-event/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zope-event/default.nix b/pkgs/development/python-modules/zope-event/default.nix
index 5d8ff0a4d2a9..290ac0984b6f 100644
--- a/pkgs/development/python-modules/zope-event/default.nix
+++ b/pkgs/development/python-modules/zope-event/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonNamespaces = [ "zope" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Event publishing system";
     homepage = "https://github.com/zopefoundation/zope.event";
