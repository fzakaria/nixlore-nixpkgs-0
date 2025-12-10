From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-fhsenv-bubblewrap: add "aarch64-linux" library mapping
Date: Wed, 10 Dec 2025 20:11:56 +0000
Message-ID: <469697.patch.0ddc2ae1fc09@nixpkgs.nixlore.dev>
In-Reply-To: <469697@nixpkgs.nixlore.dev>
References: <469697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469697/commits/0ddc2ae1fc09b9ff0a8fcd7f6b7f41a0450bd302
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` is another frequent host for FHS environments.
---
 pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index 8bfd18461a18..fb6fcc815c9b 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -51,6 +51,7 @@ let
     {
       "i686-linux" = "lib32";
       "x86_64-linux" = "lib64";
+      "aarch64-linux" = "lib64";
     }
     .${stdenv.system} or (throw "Please expand list of system with defaultLib for '${stdenv.system}'");
 
