From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy-bin: 1.39.3 -> 1.40.0
Date: Tue, 20 Oct 2026 08:58:41 +0000
Message-ID: <576299.patch.8b8b0966f989@nixpkgs.nixlore.dev>
In-Reply-To: <576299@nixpkgs.nixlore.dev>
References: <576299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576299/commits/8b8b0966f9890a1e78c30eb88ae9288f1724272c
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envoy-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
index 31fe3149042d..61cb1fa43270 100644
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ b/pkgs/by-name/en/envoy-bin/package.nix
@@ -7,7 +7,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.39.3";
+  version = "1.40.0";
   inherit (stdenvNoCC.hostPlatform) system;
   throwSystem = throw "envoy-bin is not available for ${system}.";
 
@@ -20,8 +20,8 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-ArqViCg753HJdDyubQE+RXFM2iypcL6WilqfTbJepEY=";
-      x86_64-linux = "sha256-9hZT+192RRKdMJKoLyHOPm9w0Kdf4uhhsOdBd5DywgA=";
+      aarch64-linux = "sha256-A8rMlSVhY1wLfSqCkpHzQdrb68MgUEde++cyGxu+GMI=";
+      x86_64-linux = "sha256-iqE3p9AJlM5D9hNVb1oSBwkin2O+24bu3eXMvEAsK4A=";
     }
     .${system} or throwSystem;
 in
