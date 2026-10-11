From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: 0.36.0 -> 0.37.0
Date: Sun, 11 Oct 2026 12:34:07 +0000
Message-ID: <572795.patch.a7539090d199@nixpkgs.nixlore.dev>
In-Reply-To: <572795@nixpkgs.nixlore.dev>
References: <572795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572795/commits/a7539090d199d6d350232ef1b5a7cf5b7d68aed2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incorporate https://github.com/qtile/qtile/pull/6020 becasue we need it,
to avoid doing a uneeded refactoring of the module.

(cherry picked from commit a9edf093d74059718d65f526e840ddcc7e7d0b26)
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f86180ab880..74221c76a412 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16680,7 +16680,7 @@ self: super: with self; {
 
   qtconsole = callPackage ../development/python-modules/qtconsole { };
 
-  qtile = callPackage ../development/python-modules/qtile { wlroots = pkgs.wlroots_0_19; };
+  qtile = callPackage ../development/python-modules/qtile { wlroots = pkgs.wlroots_0_20; };
 
   qtile-bonsai = callPackage ../development/python-modules/qtile-bonsai { };
 
