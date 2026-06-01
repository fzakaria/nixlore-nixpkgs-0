From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.flashinfer-python: add cuda to teams
Date: Mon, 01 Jun 2026 10:16:27 +0000
Message-ID: <526691.patch.89fdc0717f2c@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691/commits/89fdc0717f2ce053d30627db778eda9353c4b43c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flashinfer-python/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index 2498f5795b04..f64b76c91cde 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -206,6 +206,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     '';
     license = lib.licenses.asl20;
     mainProgram = "flashinfer";
+    teams = [ lib.teams.cuda ];
     maintainers = with lib.maintainers; [
       GaetanLepage
       breakds
