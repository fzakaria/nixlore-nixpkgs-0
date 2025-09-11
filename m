From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] amazon-ec2-net-utils: replace `makeWrapper` with `makeBinaryWrapper`
Date: Thu, 11 Sep 2025 06:16:30 +0000
Message-ID: <441975.patch.4498c7ac0279@nixpkgs.nixlore.dev>
In-Reply-To: <441975@nixpkgs.nixlore.dev>
References: <441975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441975/commits/4498c7ac02790da7ead97c769235175a1f400db2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ec2-net-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
index 090586b09278..097824d5f2d7 100644
--- a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
@@ -9,7 +9,7 @@
   gnused,
   installShellFiles,
   iproute2,
-  makeWrapper,
+  makeBinaryWrapper,
   nix-update-script,
   systemd,
   udevCheckHook,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-    makeWrapper
+    makeBinaryWrapper
     udevCheckHook
   ];
 
