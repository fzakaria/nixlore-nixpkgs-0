From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.flashinfer-python: add GaetanLepage to maintainers
Date: Mon, 01 Jun 2026 10:16:26 +0000
Message-ID: <526691.patch.773a15e88b21@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691/commits/773a15e88b2107b220508a848930e63dd3900a17
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flashinfer-python/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index d438494358fe..2498f5795b04 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -207,6 +207,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "flashinfer";
     maintainers = with lib.maintainers; [
+      GaetanLepage
       breakds
       daniel-fahey
     ];
