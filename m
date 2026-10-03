From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-pcf: 1.4.5 -> 1.4.6
Date: Sat, 03 Oct 2026 09:58:13 +0000
Message-ID: <569730.patch.0bc9076c7447@nixpkgs.nixlore.dev>
In-Reply-To: <569730@nixpkgs.nixlore.dev>
References: <569730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569730/commits/0bc9076c74470a5d1273a08a91d08eea909d7d89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-pcf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-pcf/package.nix b/pkgs/by-name/fr/free5gc-pcf/package.nix
index 4b870fae207b..1b5dca000490 100644
--- a/pkgs/by-name/fr/free5gc-pcf/package.nix
+++ b/pkgs/by-name/fr/free5gc-pcf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-pcf";
-  version = "1.4.5";
+  version = "1.4.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "pcf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ufgdoy3/a/mG0g58lmtVycfZPZizxWdIZ1HxlXuau6M=";
+    hash = "sha256-vGcSdgRgleX6lc8UQD4SnEs4cLWucfZdx3vvcZts/9s=";
   };
 
-  vendorHash = "sha256-4PLqeiMDM89L3IoS/UgsQyh3iiWbRyUDJuwk5oaSTMI=";
+  vendorHash = "sha256-tUPIrdKWq1jZjqLy94z44KO5EQXrVXZ3lVsO22gJZQk=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
