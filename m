From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.regex: add maintainer
Date: Sat, 27 Sep 2025 16:25:10 +0000
Message-ID: <446701.patch.5f0e71686d48@nixpkgs.nixlore.dev>
In-Reply-To: <446701@nixpkgs.nixlore.dev>
References: <446701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446701/commits/5f0e71686d4847ae4d56844779d6a7d4fad34d6b
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/regex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index d63103093516..4ca491e0e076 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
       licenses.asl20
       licenses.cnri-python
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ dwoffinden ];
   };
 }
