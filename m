From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] grpc: 1.84.1 -> 1.85.1
Date: Sun, 08 Nov 2026 09:31:18 +0000
Message-ID: <584878.patch.dfbddf4936b6@nixpkgs.nixlore.dev>
In-Reply-To: <584878@nixpkgs.nixlore.dev>
References: <584878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584878/commits/dfbddf4936b66271a900cae46019a96bc43a750c
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .nobackup                        | 0
 pkgs/by-name/gr/grpc/package.nix | 4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)
 create mode 100644 .nobackup

diff --git a/.nobackup b/.nobackup
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index f9c5b5b53d63..a96e67bce6a9 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -25,7 +25,7 @@
 # nixpkgs-update: no auto update
 stdenv.mkDerivation (finalAttrs: {
   pname = "grpc";
-  version = "1.84.1"; # N.B: if you change this, please update:
+  version = "1.85.1"; # N.B: if you change this, please update:
   # pythonPackages.grpcio
   # pythonPackages.grpcio-channelz
   # pythonPackages.grpcio-health-checking
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "grpc";
     repo = "grpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+QV48Mf4TZPwqBbvAhNYwDMiYBaMtu+3cUh690EUknI=";
+    hash = "sha256-V9X8gjgNkSKFRMybaQTqz4fPWYnvfukqY/Tj1FPZuiw=";
     fetchSubmodules = true;
   };
 
