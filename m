From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/46] python3Packages.langid: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:46:40 +0000
Message-ID: <476658.patch.a5754179b96f@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/a5754179b96ffd07dd0933dbe67d093158be4b9d
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langid/default.nix b/pkgs/development/python-modules/langid/default.nix
index 0430c1f55ae7..efb1ea013617 100644
--- a/pkgs/development/python-modules/langid/default.nix
+++ b/pkgs/development/python-modules/langid/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage rec {
     mainProgram = "langid";
     homepage = "https://pypi.org/project/langid/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ mbalatsko ];
+    maintainers = [ ];
   };
 }
