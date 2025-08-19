From: "Alexis Simon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] remove maintainer: alxsimon
Date: Tue, 19 Aug 2025 08:10:42 +0000
Message-ID: <434934.patch.c257a5cdcdfe@nixpkgs.nixlore.dev>
In-Reply-To: <434934@nixpkgs.nixlore.dev>
References: <434934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434934/commits/c257a5cdcdfe21b03ce23fba0cc215f5ff994277
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/demesdraw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/demesdraw/default.nix b/pkgs/development/python-modules/demesdraw/default.nix
index 35a51048d81d..63fb0f38e06b 100644
--- a/pkgs/development/python-modules/demesdraw/default.nix
+++ b/pkgs/development/python-modules/demesdraw/default.nix
@@ -53,6 +53,6 @@ buildPythonPackage rec {
     mainProgram = "demesdraw";
     homepage = "https://github.com/grahamgower/demesdraw";
     license = licenses.isc;
-    maintainers = with maintainers; [ alxsimon ];
+    maintainers = with maintainers; [ ];
   };
 }
