From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/46] python3Packages.pytest-harvest: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:46:51 +0000
Message-ID: <476658.patch.7c10168f1de8@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/7c10168f1de83a534af54e1de9f2e292df716d86
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-harvest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-harvest/default.nix b/pkgs/development/python-modules/pytest-harvest/default.nix
index 7f34250f9969..6b1e340d100e 100644
--- a/pkgs/development/python-modules/pytest-harvest/default.nix
+++ b/pkgs/development/python-modules/pytest-harvest/default.nix
@@ -66,6 +66,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/smarie/python-pytest-harvest";
     changelog = "https://github.com/smarie/python-pytest-harvest/releases/tag/${version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mbalatsko ];
+    maintainers = [ ];
   };
 }
