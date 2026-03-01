From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] handout: drop maintainer averelld
Date: Sun, 01 Mar 2026 12:43:59 +0000
Message-ID: <495511.patch.0c510fcac75d@nixpkgs.nixlore.dev>
In-Reply-To: <495511@nixpkgs.nixlore.dev>
References: <495511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495511/commits/0c510fcac75d5880e93db995f67d1dda70a5fd7a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/handout/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/handout/default.nix b/pkgs/development/python-modules/handout/default.nix
index 74560b630e9d..fedcbf7d23cf 100644
--- a/pkgs/development/python-modules/handout/default.nix
+++ b/pkgs/development/python-modules/handout/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage rec {
     description = "Turn Python scripts into handouts with Markdown and figures";
     homepage = "https://github.com/danijar/handout";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ averelld ];
+    maintainers = [ ];
   };
 }
