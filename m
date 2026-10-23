From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy-bin: 1.40.0 -> 1.40.1
Date: Fri, 23 Oct 2026 10:50:30 +0000
Message-ID: <577756.patch.6df98fc447b8@nixpkgs.nixlore.dev>
In-Reply-To: <577756@nixpkgs.nixlore.dev>
References: <577756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577756/commits/6df98fc447b891120bac49d009b7aaf079e2404e
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envoy-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
index 61cb1fa43270..2c67a182c8aa 100644
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ b/pkgs/by-name/en/envoy-bin/package.nix
@@ -7,7 +7,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.40.0";
+  version = "1.40.1";
   inherit (stdenvNoCC.hostPlatform) system;
   throwSystem = throw "envoy-bin is not available for ${system}.";
 
@@ -20,8 +20,8 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-A8rMlSVhY1wLfSqCkpHzQdrb68MgUEde++cyGxu+GMI=";
-      x86_64-linux = "sha256-iqE3p9AJlM5D9hNVb1oSBwkin2O+24bu3eXMvEAsK4A=";
+      aarch64-linux = "sha256-LKRGgkDSd7OvC4ab6jshpYlFvFF+8sJjvle9VDHoBJg=";
+      x86_64-linux = "sha256-cQRzS6Str1Baz/GSzd9UJ/t7DFOCeiA5Fxlp+y1pQGA=";
     }
     .${system} or throwSystem;
 in
