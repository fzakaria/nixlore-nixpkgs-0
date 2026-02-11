From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] knossosnet: add AVALONIA_TELEMETRY_OPTOUT
Date: Wed, 11 Feb 2026 23:43:49 +0000
Message-ID: <489579.patch.37059b8e14e5@nixpkgs.nixlore.dev>
In-Reply-To: <489579@nixpkgs.nixlore.dev>
References: <489579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489579/commits/37059b8e14e5b97af2511301b5b41a8318197173
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 37a7184e6ae7..46d3900d4e37 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -28,6 +28,10 @@ buildDotnetModule rec {
 
   runtimeDeps = [ openal ];
 
+  env = {
+    AVALONIA_TELEMETRY_OPTOUT = "1";
+  };
+
   nativeBuildInputs = [ copyDesktopItems ];
 
   desktopItems = [
