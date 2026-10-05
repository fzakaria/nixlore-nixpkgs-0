From: "Tyson-Tien Nguyen" <TysonNguyen0111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-cli: 1.2.16 -> 1.3.0
Date: Mon, 05 Oct 2026 23:29:36 +0000
Message-ID: <570668.patch.255811bb5f58@nixpkgs.nixlore.dev>
In-Reply-To: <570668@nixpkgs.nixlore.dev>
References: <570668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570668/commits/255811bb5f581918625d2a309b847b4da1af69a2
X-GitHub-Login: TysonTien0111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index 83889ebbc360..8b28bddb5c9d 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -6,8 +6,8 @@
   versionCheckHook,
 }:
 let
-  version = "1.2.16";
-  buildId = "5594158052802560";
+  version = "1.3.0";
+  buildId = "4798979184132096";
   wholeVersion = "${version}-${buildId}";
 
   throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
@@ -15,15 +15,15 @@ let
   sourceData = {
     x86_64-linux = fetchurl {
       url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/linux-x64/cli_linux_x64.tar.gz";
-      hash = "sha256-1CR0MOBM69vhypPZzLSDzS89rrTNsKzlpxzRMOC9q4Q=";
+      hash = "sha256-9iOePTzUYOVcQixTzfYkcse36GttJc3eZLS8/mFCM6M=";
     };
     aarch64-linux = fetchurl {
       url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/linux-arm/cli_linux_arm64.tar.gz";
-      hash = "sha256-ptJp0nZOVjarK82nO3jFh/6dAOrXZ6o5dFdCKVhe4NM=";
+      hash = "sha256-oWzU9CFWAl+J9jfzQYzzdn+aRDb4YAvmC+KBvtuM5gQ=";
     };
     aarch64-darwin = fetchurl {
       url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/${wholeVersion}/darwin-arm/cli_mac_arm64.tar.gz";
-      hash = "sha256-l7A+o+kJFuDIpJ7ephVAb47GkEfd4XIopHjBhURF0yo=";
+      hash = "sha256-UKRC5ztTlQmnYgAYg/NiVTO6NvJ8ArEcldUcyJlEBdg=";
     };
   };
 in
