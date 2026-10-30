From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulsar: 1.133.0 -> 1.133.1
Date: Fri, 30 Oct 2026 20:07:42 +0000
Message-ID: <581114.patch.9890ec4b5181@nixpkgs.nixlore.dev>
In-Reply-To: <581114@nixpkgs.nixlore.dev>
References: <581114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581114/commits/9890ec4b51811606149b0ea14fe778cc955b429c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pulsar-edit/pulsar/blob/v1.133.1/CHANGELOG.md
---
 pkgs/by-name/pu/pulsar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index 085ae2991478..7f6af8ce6e2c 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -110,7 +110,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pulsar";
-  version = "1.133.0";
+  version = "1.133.1";
 
   src =
     finalAttrs.passthru.srcs.${stdenv.hostPlatform.system}
@@ -119,11 +119,11 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.srcs = {
     x86_64-linux = fetchurl {
       url = "https://github.com/pulsar-edit/pulsar/releases/download/v${finalAttrs.version}/Linux.pulsar-${finalAttrs.version}.tar.gz";
-      hash = "sha256-8FBt+sR6LO9TrP07jViGHlFL0P2JczHEhMRxKOFfBZA=";
+      hash = "sha256-zJtdZQFEJnQ4PUNwOiZKphsHbLV0QbJ8XT+AxSWN3tk=";
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/pulsar-edit/pulsar/releases/download/v${finalAttrs.version}/ARM.Linux.pulsar-${finalAttrs.version}-arm64.tar.gz";
-      hash = "sha256-mvgHu3RVBc1QFNViTOalZkTQFkURzxbYmSM0i9M27Ss=";
+      hash = "sha256-hH0/z+zUB/1EBIVClBJIhWhpb/Gdg0WhC65fUq43f1Y=";
     };
   };
 
