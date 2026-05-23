From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/30] nixos/release{,-small}: add nixosTests.simple-container
Date: Sat, 23 May 2026 11:53:09 +0000
Message-ID: <523327.patch.70558450409e@nixpkgs.nixlore.dev>
In-Reply-To: <523327@nixpkgs.nixlore.dev>
References: <523327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523327/commits/70558450409e91a92d4a50b6fb2676cf0305cd5c
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixosTests.simple-vm but using an nspawn container
---
 nixos/release-combined.nix | 1 +
 nixos/release-small.nix    | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index faa47068e706..d6ec21f82226 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -202,6 +202,7 @@ rec {
         (onFullSupported "nixos.tests.proxy")
         (onFullSupported "nixos.tests.sddm.default")
         (onFullSupported "nixos.tests.shadow")
+        (onFullSupported "nixos.tests.simple-container")
         (onFullSupported "nixos.tests.simple-vm")
         (onFullSupported "nixos.tests.sway")
         (onFullSupported "nixos.tests.switchTest")
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index a6a3addd3bfc..8db36109abf7 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -67,6 +67,7 @@ rec {
         php
         predictable-interface-names
         proxy
+        simple-container
         simple-vm
         ;
       latestKernel = {
@@ -165,6 +166,7 @@ rec {
           "nixos.tests.predictable-interface-names.unpredictable"
           "nixos.tests.predictable-interface-names.unpredictableNetworkd"
           "nixos.tests.proxy"
+          "nixos.tests.simple-container"
           "nixos.tests.simple-vm"
           "nixpkgs.jdk"
           "nixpkgs.tests.stdenv.tests-stdenv-gcc-stageCompare"
