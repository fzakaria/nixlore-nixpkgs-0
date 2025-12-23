From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3.pkgs.xkbcommon: add doronbehar to maintainers
Date: Tue, 23 Dec 2025 13:09:08 +0000
Message-ID: <473576.patch.6b2d0d94b8ad@nixpkgs.nixlore.dev>
In-Reply-To: <473576@nixpkgs.nixlore.dev>
References: <473576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473576/commits/6b2d0d94b8ad342082499b1d259e0a5a6ed82155
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xkbcommon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xkbcommon/default.nix b/pkgs/development/python-modules/xkbcommon/default.nix
index f842b6c6a4e3..b5edf3cc2415 100644
--- a/pkgs/development/python-modules/xkbcommon/default.nix
+++ b/pkgs/development/python-modules/xkbcommon/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/sde1000/python-xkbcommon";
     description = "Python bindings for libxkbcommon using cffi";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ chvp ];
+    maintainers = with lib.maintainers; [
+      chvp
+      doronbehar
+    ];
   };
 }
