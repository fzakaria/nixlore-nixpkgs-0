From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpthread-stubs: enable strictDeps
Date: Sun, 18 Oct 2026 15:49:07 +0000
Message-ID: <575644.patch.fc5ec7f2b84d@nixpkgs.nixlore.dev>
In-Reply-To: <575644@nixpkgs.nixlore.dev>
References: <575644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575644/commits/fc5ec7f2b84df91fc369c78133b3de751ae01c87
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpthread-stubs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpthread-stubs/package.nix b/pkgs/by-name/li/libpthread-stubs/package.nix
index c55a3fb36b3b..77c5ca34ade0 100644
--- a/pkgs/by-name/li/libpthread-stubs/package.nix
+++ b/pkgs/by-name/li/libpthread-stubs/package.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WdpWbezOunwqeXCkoDtI2ZBfEmL/lEEKZJIk4z0kQrw=";
   };
 
+  strictDeps = true;
+
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
