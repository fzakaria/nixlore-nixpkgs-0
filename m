From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mypy-extensions: adopt
Date: Tue, 27 Oct 2026 18:53:04 +0000
Message-ID: <579753.patch.077cfccd3b82@nixpkgs.nixlore.dev>
In-Reply-To: <579753@nixpkgs.nixlore.dev>
References: <579753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579753/commits/077cfccd3b8218eda0cb54734996660cf0a134e6
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/extensions.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy/extensions.nix b/pkgs/development/python-modules/mypy/extensions.nix
index fc8c85baae80..6c21dfaada96 100644
--- a/pkgs/development/python-modules/mypy/extensions.nix
+++ b/pkgs/development/python-modules/mypy/extensions.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     description = "Experimental type system extensions for programs checked with the mypy typechecker";
     homepage = "https://www.mypy-lang.org";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
   };
 }
