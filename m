From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy-bin: 1.37.4 -> 1.37.6
Date: Mon, 31 Aug 2026 06:38:26 +0000
Message-ID: <558261.patch.eba104577bb8@nixpkgs.nixlore.dev>
In-Reply-To: <558261@nixpkgs.nixlore.dev>
References: <558261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558261/commits/eba104577bb8a79b8574b1301206ad03e0db01f4
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/envoyproxy/envoy/releases
https://github.com/envoyproxy/envoy/releases/tag/v1.37.6
Fixes: CVE-2026-73511
Fixes: CVE-2026-73512
Fixes: CVE-2026-73513
Fixes: CVE-2026-73546
Fixes: CVE-2026-73547
Fixes: CVE-2026-73548
Fixes: CVE-2026-73549
Fixes: CVE-2026-73550
Fixes: CVE-2026-73551
Fixes: CVE-2026-73552
Fixes: CVE-2026-73553
Fixes: CVE-2026-73572
Fixes: CVE-2026-73521
Fixes: CVE-2026-47205
Fixes: CVE-2026-47207
Fixes: CVE-2026-47221
Fixes: CVE-2026-47220
Fixes: CVE-2026-47775
Fixes: CVE-2026-48044
Fixes: CVE-2026-47204
Fixes: CVE-2026-47692
Fixes: CVE-2026-47778
Fixes: CVE-2026-48042
Fixes: CVE-2026-48090
Fixes: CVE-2026-48497
Fixes: CVE-2026-48743
Fixes: CVE-2026-48706
Fixes: GHSA-p7c7-7c47-pwch

Not-cherry-picked-because: security fix, not a backport
---
 pkgs/by-name/en/envoy-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
index 7350736f1712..34075bc55f38 100644
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ b/pkgs/by-name/en/envoy-bin/package.nix
@@ -7,7 +7,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.37.4";
+  version = "1.37.6";
   inherit (stdenvNoCC.hostPlatform) system;
   throwSystem = throw "envoy-bin is not available for ${system}.";
 
@@ -20,8 +20,8 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-y5WLtcHpEkYoPHOcCPDpE+d5nJd5Hn26G6znsd6ljuA=";
-      x86_64-linux = "sha256-i8e/dn5revJhxLboUYk1bzC8fmx4ERnp2RHfHXRfgKg=";
+      aarch64-linux = "sha256-dX/hh6gIPwNF6x7q5pS3+09b54sAVCxCy4SfWhaMSBg=";
+      x86_64-linux = "sha256-gQWRigH5aMbPx9EIk4xQgEYuKRMyrxeB0NEUtqBk+U8=";
     }
     .${system} or throwSystem;
 in
