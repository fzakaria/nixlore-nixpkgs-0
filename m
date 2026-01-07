From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/57] home-assistant-custom-lovelace-modules.lg-webos-remote-control: 2.0.3 -> 2.0.4
Date: Wed, 07 Jan 2026 18:10:46 +0000
Message-ID: <477824.patch.2e54995c87b7@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/2e54995c87b7181f90651841b5de1d64142d6293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/madmicio/LG-WebOS-Remote-Control/compare/2.0.3...2.0.4
---
 .../lg-webos-remote-control/package.nix                       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
index 21a5e5fb99e6..680d00ea6ab2 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "lg-webos-remote-control";
-  version = "2.0.3";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "madmicio";
     repo = "LG-WebOS-Remote-Control";
     rev = version;
-    hash = "sha256-ICOAi8q8dWrBFCv18JYSWc6MIwqxfDXOcc6kCKLGehs=";
+    hash = "sha256-Da/43D2PPL7ElwukJ6VR+O/c3z1UPnxrDW4oMWbWwr0=";
   };
 
   npmDepsHash = "sha256-kN+i0ic1JWs6kqnAliiO4yVMDXwfZaQsRGKeV9A0MxE=";
