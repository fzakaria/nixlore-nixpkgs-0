From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy-bin: 1.37.6 -> 1.37.11
Date: Tue, 20 Oct 2026 09:08:46 +0000
Message-ID: <576306.patch.c5e0d0ad1636@nixpkgs.nixlore.dev>
In-Reply-To: <576306@nixpkgs.nixlore.dev>
References: <576306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576306/commits/c5e0d0ad1636e193933450f1807f3dee32438b2c
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/envoyproxy/envoy/releases
https://github.com/envoyproxy/envoy/releases/tag/v1.37.11
https://github.com/envoyproxy/envoy/releases/tag/v1.37.10
https://github.com/envoyproxy/envoy/releases/tag/v1.37.9
https://github.com/envoyproxy/envoy/releases/tag/v1.37.8
https://github.com/envoyproxy/envoy/releases/tag/v1.37.7

Fixes: CVE-2026-35189
Fixes: GHSA-8vc2-jrm4-835w
Fixes: GHSA-47vj-9r25-wv5j
Fixes: CVE-2026-54786
Fixes: CVE-2026-54786
Fixes: eMudhra intermediate CA compromise

Not-cherry-picked-because: security fix, not a backport
---
 pkgs/by-name/en/envoy-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
index 34075bc55f38..f89b50120f8d 100644
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ b/pkgs/by-name/en/envoy-bin/package.nix
@@ -7,7 +7,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.37.6";
+  version = "1.37.11";
   inherit (stdenvNoCC.hostPlatform) system;
   throwSystem = throw "envoy-bin is not available for ${system}.";
 
@@ -20,8 +20,8 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-dX/hh6gIPwNF6x7q5pS3+09b54sAVCxCy4SfWhaMSBg=";
-      x86_64-linux = "sha256-gQWRigH5aMbPx9EIk4xQgEYuKRMyrxeB0NEUtqBk+U8=";
+      aarch64-linux = "sha256-Pad6QONQKcHe3d5tN0ck1c5hmkUsTQhakoxcQI9RMRE=";
+      x86_64-linux = "sha256-uevu07pv68wJQ4EL3cJ/ZoB86vmxU40+bbFChPvLHOg=";
     }
     .${system} or throwSystem;
 in
