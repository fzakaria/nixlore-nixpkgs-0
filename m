From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mypy: adopt
Date: Tue, 27 Oct 2026 18:53:03 +0000
Message-ID: <579753.patch.cceadf833e87@nixpkgs.nixlore.dev>
In-Reply-To: <579753@nixpkgs.nixlore.dev>
References: <579753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579753/commits/cceadf833e870806609c3525c77338d1678713e1
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index 29bb56efc2e3..ac81e30ebde3 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -155,6 +155,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/python/mypy";
     license = lib.licenses.mit;
     mainProgram = "mypy";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
   };
 }
