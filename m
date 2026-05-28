From: "Domenic Marcelli" <spartanxd31@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnissa-horizon-client: 2512->2605
Date: Thu, 28 May 2026 20:48:14 +0000
Message-ID: <525347.patch.2700478faf62@nixpkgs.nixlore.dev>
In-Reply-To: <525347@nixpkgs.nixlore.dev>
References: <525347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525347/commits/2700478faf627c9abaab7adf6fa66700a5750153
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a118c9f7f4b76b482e93069ea16d9abb58d263a8)
---
 pkgs/by-name/om/omnissa-horizon-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 4ed8fe92d48d..bcc6acb420eb 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -12,7 +12,7 @@
   configText ? "",
 }:
 let
-  version = "2512";
+  version = "2605";
 
   sysArch =
     if stdenv.hostPlatform.system == "x86_64-linux" then
@@ -39,8 +39,8 @@ let
     pname = "omnissa-horizon-files";
     inherit version;
     src = fetchurl {
-      url = "https://download3.omnissa.com/software/CART26FQ4_LIN_2512_TARBALL/Omnissa-Horizon-Client-Linux-2512-8.17.0-20187591429.tar.gz";
-      hash = "sha256-dYvP3W/tciqwazuVu4ib9gB98JUJykczd7sPCUih/Ew=";
+      url = "https://download3.omnissa.com/software/CART27FQ1_LIN_2603_TARBALL/Omnissa-Horizon-Client-Linux-2603-8.18.0-24120621798.tar.gz";
+      hash = "sha256:acd30479cec91ee693bbd685880fa3834f3678f8dd336511bb9d732f134f71d7";
     };
     nativeBuildInputs = [ makeWrapper ];
     installPhase = ''
