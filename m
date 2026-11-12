From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.panel: add sarahec as maintainer
Date: Thu, 12 Nov 2026 20:52:54 +0000
Message-ID: <587368.patch.d06f0a1b591b@nixpkgs.nixlore.dev>
In-Reply-To: <587368@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368/commits/d06f0a1b591bb35b81081566422df3e0726d87f7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panel/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index 644cd50e49a8..e465ead04272 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -67,6 +67,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/holoviz/panel";
     changelog = "https://github.com/holoviz/panel/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ locnide ];
+    maintainers = with lib.maintainers; [
+      locnide
+      sarahec
+    ];
   };
 })
