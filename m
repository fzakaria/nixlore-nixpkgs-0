From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3.pkgs.qtile: add doronbehar to maintainers
Date: Tue, 23 Dec 2025 13:09:10 +0000
Message-ID: <473576.patch.c4ed6a99c804@nixpkgs.nixlore.dev>
In-Reply-To: <473576@nixpkgs.nixlore.dev>
References: <473576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473576/commits/c4ed6a99c8049e1df1b8652bd7e4f29ba19ef4bf
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index cba3fc7c39a7..e87824dc9575 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -125,6 +125,7 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       arjan-s
       sigmanificient
+      doronbehar
     ];
   };
 }
