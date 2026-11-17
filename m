From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcx: 1.7.1 -> 1.8.0
Date: Tue, 17 Nov 2026 18:53:27 +0000
Message-ID: <589611.patch.ecd9e23f1a26@nixpkgs.nixlore.dev>
In-Reply-To: <589611@nixpkgs.nixlore.dev>
References: <589611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589611/commits/ecd9e23f1a267f6d180785526a32c69f2e5f7ead
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
index fce585288178..648740613909 100644
--- a/pkgs/by-name/gc/gcx/package.nix
+++ b/pkgs/by-name/gc/gcx/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gcx";
-  version = "1.7.1";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "gcx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-glLKkBnz1mED6uigFhYtjVo9viA0Zc3YO8qVEMKrbFQ=";
+    hash = "sha256-D2CfVp9RyecupO3GbPHEJ8+hJglGdrypWwHJsWfM+W8=";
   };
 
-  vendorHash = "sha256-JwePANLpaGvN4usHYhQLOga8p3Ww4ahfD/vzp6Xeu/g=";
+  vendorHash = "sha256-dinvIeRZDlA6tIWcxPBBWaOdjw2sLuTEpQaIUJjqXUo=";
 
   subPackages = [ "cmd/gcx" ];
 
