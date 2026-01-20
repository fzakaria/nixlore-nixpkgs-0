From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvscode-server: build with nodejs_22
Date: Tue, 20 Jan 2026 21:22:24 +0000
Message-ID: <482079.patch.e3cd37e8b972@nixpkgs.nixlore.dev>
In-Reply-To: <482079@nixpkgs.nixlore.dev>
References: <482079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482079/commits/e3cd37e8b972bb4ae84c7a679d85067ca7265c40
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvscode-server/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvscode-server/package.nix b/pkgs/by-name/op/openvscode-server/package.nix
index 8fdde59bcfe9..9920ed2b1447 100644
--- a/pkgs/by-name/op/openvscode-server/package.nix
+++ b/pkgs/by-name/op/openvscode-server/package.nix
@@ -10,7 +10,7 @@
   git,
   pkg-config,
   runCommand,
-  nodejs,
+  nodejs_22,
   node-gyp,
   libsecret,
   libkrb5,
@@ -22,6 +22,8 @@
 }:
 let
 
+  nodejs = nodejs_22;
+
   system = stdenv.hostPlatform.system;
 
   vsBuildTarget =
