From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.keras: unmark as broken
Date: Sat, 27 Sep 2025 21:12:38 +0000
Message-ID: <446771.patch.7a690fd41054@nixpkgs.nixlore.dev>
In-Reply-To: <446771@nixpkgs.nixlore.dev>
References: <446771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446771/commits/7a690fd410546df1e11bb2da9e57e242b4e788b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index a1aa7438c423..93f8a3a14784 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -214,7 +214,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/keras-team/keras/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    # Not yet released for tensorflow >= 2.20.0
-    broken = lib.versionAtLeast tensorflow.version "2.20";
   };
 }
