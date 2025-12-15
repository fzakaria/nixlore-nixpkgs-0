From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ducker: 0.5.5 -> 0.5.6
Date: Mon, 15 Dec 2025 20:58:50 +0000
Message-ID: <471145.patch.691a0bf0197e@nixpkgs.nixlore.dev>
In-Reply-To: <471145@nixpkgs.nixlore.dev>
References: <471145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471145/commits/691a0bf0197e9bf2786985a8fd1bd2a8827adf59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/ducker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/ducker/package.nix b/pkgs/by-name/du/ducker/package.nix
index 05e67a49b7b2..8283887b7726 100644
--- a/pkgs/by-name/du/ducker/package.nix
+++ b/pkgs/by-name/du/ducker/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "ducker";
-  version = "0.5.5";
+  version = "0.5.6";
 
   src = fetchFromGitHub {
     owner = "robertpsoane";
     repo = "ducker";
     tag = "v${version}";
-    sha256 = "sha256-NhHAEVxGMyHw0oZvRV/9G1WeOdpkLOv2WSE0N7iYelU=";
+    sha256 = "sha256-aGqZlRIE4yjBzdHuONagQc7ePHcj1hOHszX6eKNxy+A=";
   };
 
-  cargoHash = "sha256-sw9bC4y5GzhPVaFnPi/mvjQ9UGzieUQxXefZSo/uyEU=";
+  cargoHash = "sha256-gkckXyKPiJTbIVAfUyOrJPQcvU/Cu9OcRsf4NG7Ve/M=";
 
   meta = {
     description = "Terminal app for managing docker containers, inspired by K9s";
