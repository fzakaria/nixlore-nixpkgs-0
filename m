From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcx: 1.6.0 -> 1.7.1
Date: Tue, 27 Oct 2026 00:36:47 +0000
Message-ID: <579460.patch.8e21436adb87@nixpkgs.nixlore.dev>
In-Reply-To: <579460@nixpkgs.nixlore.dev>
References: <579460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579460/commits/8e21436adb87034a3a2df6cc578d823aa31035bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
index 126624e023c9..fce585288178 100644
--- a/pkgs/by-name/gc/gcx/package.nix
+++ b/pkgs/by-name/gc/gcx/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gcx";
-  version = "1.6.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "gcx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3F7I6R9Gliu6tqqaCF7ZCGcrxYDhRcWgcXt9Sun8eVg=";
+    hash = "sha256-glLKkBnz1mED6uigFhYtjVo9viA0Zc3YO8qVEMKrbFQ=";
   };
 
-  vendorHash = "sha256-yGc6CjduoAAEybFRvVzolZBMbIhqr5M7YLcwd4zGft8=";
+  vendorHash = "sha256-JwePANLpaGvN4usHYhQLOga8p3Ww4ahfD/vzp6Xeu/g=";
 
   subPackages = [ "cmd/gcx" ];
 
