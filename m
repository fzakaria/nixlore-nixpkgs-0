From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3.pkgs.pywlroots: add doronbehar to maintainers
Date: Tue, 23 Dec 2025 13:09:07 +0000
Message-ID: <473576.patch.1bbd720e03fb@nixpkgs.nixlore.dev>
In-Reply-To: <473576@nixpkgs.nixlore.dev>
References: <473576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473576/commits/1bbd720e03fbf58e3c4d2ba1b615870f641db35d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywlroots/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
index b5a2a7539c8e..ac99f9d6b957 100644
--- a/pkgs/development/python-modules/pywlroots/default.nix
+++ b/pkgs/development/python-modules/pywlroots/default.nix
@@ -65,6 +65,9 @@ buildPythonPackage rec {
     description = "Python bindings to wlroots using cffi";
     license = lib.licenses.ncsa;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ chvp ];
+    maintainers = with lib.maintainers; [
+      chvp
+      doronbehar
+    ];
   };
 }
