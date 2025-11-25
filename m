From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orbstack: 2.0.4-19887 -> 2.0.5-19905
Date: Tue, 25 Nov 2025 17:33:04 +0000
Message-ID: <464998.patch.0a5d5090fb67@nixpkgs.nixlore.dev>
In-Reply-To: <464998@nixpkgs.nixlore.dev>
References: <464998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464998/commits/0a5d5090fb6795d944b91f7d788234fa1c26bcf4
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbstack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
index a449820edc80..eb888578f63a 100644
--- a/pkgs/by-name/or/orbstack/package.nix
+++ b/pkgs/by-name/or/orbstack/package.nix
@@ -6,15 +6,15 @@
 }:
 let
   inherit (stdenvNoCC.hostPlatform) system;
-  version = "2.0.4-19887";
+  version = "2.0.5-19905";
   sourceData = {
     aarch64-darwin = {
       arch = "arm64";
-      hash = "sha256-uog0B1Dro5lkSMDWr+FOvmeH/ue3NoNNvIUR/+FZENs=";
+      hash = "sha256-YBiJVRzf3H/u4Ui3/bBID6C6XA2wvo8cBH/IQIhqdXE=";
     };
     x86_64-darwin = {
       arch = "amd64";
-      hash = "sha256-lLj4BlSG01CMYCVBWuASjxCjrczv7mbC1iXM0WgWHtw=";
+      hash = "sha256-qFj6Lc0m9/dc1/mcJO0aafRZs5vyCQyCb5l+zJwdF+s=";
     };
   };
   sources = lib.mapAttrs (
