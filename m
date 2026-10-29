From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdaq: 3.0.27 -> 3.0.29
Date: Thu, 29 Oct 2026 12:16:06 +0000
Message-ID: <580489.patch.2a8c13d3b14e@nixpkgs.nixlore.dev>
In-Reply-To: <580489@nixpkgs.nixlore.dev>
References: <580489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580489/commits/2a8c13d3b14ee4e8d8892adc2233ab3ee20c6d3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdaq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdaq/package.nix b/pkgs/by-name/li/libdaq/package.nix
index 06a350101665..9296f35b5c53 100644
--- a/pkgs/by-name/li/libdaq/package.nix
+++ b/pkgs/by-name/li/libdaq/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdaq";
-  version = "3.0.27";
+  version = "3.0.29";
 
   src = fetchFromGitHub {
     owner = "snort3";
     repo = "libdaq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EWWPmM3BJG6Js6RjAU+Z74cn9Xo6QTj7vuO0KgC0iLc=";
+    hash = "sha256-c3EippNjcpRmXeVgJ8liu2h6dOCau1vk+28etbPzeAo=";
   };
 
   nativeBuildInputs = [
