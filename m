From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] envoy-bin: 1.36.5 -> 1.36.8
Date: Thu, 25 Jun 2026 11:08:24 +0000
Message-ID: <535248.patch.f1aa38b1c52c@nixpkgs.nixlore.dev>
In-Reply-To: <535248@nixpkgs.nixlore.dev>
References: <535248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535248/commits/f1aa38b1c52c4c7b7e092749888d0362274fc558
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/envoyproxy/envoy/releases/tag/v1.36.8
https://github.com/envoyproxy/envoy/releases/tag/v1.36.7
https://github.com/envoyproxy/envoy/releases/tag/v1.36.6
Fixes: CVE-2026-47774
Fixes: CVE-2026-27135

Not-cherry-picked-because: security fix, not a backport
---
 pkgs/by-name/en/envoy-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
index 03c2c2899153..76ce67bc22f6 100644
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ b/pkgs/by-name/en/envoy-bin/package.nix
@@ -8,7 +8,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.36.5";
+  version = "1.36.8";
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "envoy-bin is not available for ${system}.";
 
@@ -21,8 +21,8 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-vpqqORQ7EKFOGDJAzMqPJeLVEtckHVstO8xhQeWbOD0=";
-      x86_64-linux = "sha256-Cr8NSvcI43QmaVpYkpTQbshoACmX6cii5SkUmfwZCxI=";
+      aarch64-linux = "sha256-v1UqQEhoukbWhYeH8DWzWtQo7Kbn1u4JO48H+4PCBko=";
+      x86_64-linux = "sha256-oWHbu5QRYiBHGWgGEiQN5yMPbCyh8QQcBxHSUqAJtUo=";
     }
     .${system} or throwSystem;
 in
