From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutecosmic: 0.1-unstable-2026-01-21 -> 0.1-unstable-2026-03-25
Date: Thu, 26 Mar 2026 07:05:59 +0000
Message-ID: <503626.patch.06ebaafd7919@nixpkgs.nixlore.dev>
In-Reply-To: <503626@nixpkgs.nixlore.dev>
References: <503626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503626/commits/06ebaafd791966ad552cab8ac2dd9d6e97d181d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutecosmic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
index 22e2911af036..cbdd6ae9c449 100644
--- a/pkgs/by-name/cu/cutecosmic/package.nix
+++ b/pkgs/by-name/cu/cutecosmic/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cutecosmic";
-  version = "0.1-unstable-2026-01-21";
+  version = "0.1-unstable-2026-03-25";
 
   src = fetchFromGitHub {
     owner = "IgKh";
     repo = "cutecosmic";
-    rev = "8e584418f69eeeaee8574c4a48cc92ef27fd610e";
-    hash = "sha256-jKiO+WlNHM1xavKdB6PrGd3HmTgnyL1vjh0Ps1HcWx4=";
+    rev = "441c5ac05b85dd7afeaf02689af7de7428717c6b";
+    hash = "sha256-NMRP9QeN+57pUyA0/xynITJyWrCu/Eg2ZvGzDBzfmvQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
