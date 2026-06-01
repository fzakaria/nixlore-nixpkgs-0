From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.flashinfer-python: remove inactive maintainers
Date: Mon, 01 Jun 2026 10:16:28 +0000
Message-ID: <526691.patch.16ab6ece83e6@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691/commits/16ab6ece83e65d4b1c8f2c72d4b74093a253bb63
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flashinfer-python/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index f64b76c91cde..83f8954d7c93 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -209,8 +209,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     teams = [ lib.teams.cuda ];
     maintainers = with lib.maintainers; [
       GaetanLepage
-      breakds
-      daniel-fahey
     ];
   };
 })
