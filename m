From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lifecycled: 3.6.0 -> 3.7.1
Date: Thu, 22 Oct 2026 14:28:13 +0000
Message-ID: <577402.patch.68fda4dda441@nixpkgs.nixlore.dev>
In-Reply-To: <577402@nixpkgs.nixlore.dev>
References: <577402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577402/commits/68fda4dda441e7d89ac1e83ef871f83ef6e11bc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lifecycled/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lifecycled/package.nix b/pkgs/by-name/li/lifecycled/package.nix
index f86ac9790dc2..8c8d3587e2ce 100644
--- a/pkgs/by-name/li/lifecycled/package.nix
+++ b/pkgs/by-name/li/lifecycled/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lifecycled";
-  version = "3.6.0";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "lifecycled";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-4xHtibZk3LERp2Klh6rqUOdEwghChQ8CpbgFoc7nedM=";
+    sha256 = "sha256-ljZ1w57YwnNW84zi8Oho84zc3KN1IArHUccKQrhXKlQ=";
   };
 
-  vendorHash = "sha256-8IVw/vSrt7u9SgUGML8Q52UQ0XKUivr/TCxz/ncFe7s=";
+  vendorHash = "sha256-OJodZspW02qHvLg/eZe0PbTPAn/PsA4YPgzszdu09+w=";
 
   postInstall = ''
     mkdir -p $out/lib/systemd/system
