From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.62 -> 6.18.63
Date: Wed, 11 Nov 2026 06:29:18 +0000
Message-ID: <586577.patch.f3a91fc553a5@nixpkgs.nixlore.dev>
In-Reply-To: <586577@nixpkgs.nixlore.dev>
References: <586577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586577/commits/f3a91fc553a53e60e8f41e05b8791b3b6ee8e9a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.63-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.62-xanmod1..6.18.63-xanmod1?from_project_id=51590166

(cherry picked from commit 267cd2e968093c5af2b2564aaa2f6e985adc3b67)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 48564e377388..86e96527a93d 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.62";
-      hash = "sha256-fBcPeCHyTSUSOduHy7seNabjD+8+wvwUxo1YeejR5ko=";
+      version = "6.18.63";
+      hash = "sha256-x5EQB7YmfNRiJ4QdTbNFUbYL2cWIYaxeuANG8UUUa7U=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
