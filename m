From: "Willi Carlsen" <carlsenwilli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanactl: 0.0.6 -> 0.1.0
Date: Mon, 28 Jul 2025 07:15:01 +0000
Message-ID: <429013.patch.cad06f8cd651@nixpkgs.nixlore.dev>
In-Reply-To: <429013@nixpkgs.nixlore.dev>
References: <429013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429013/commits/cad06f8cd6512a49adff51d96952f3185c9aa88a
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Willi Carlsen <carlsenwilli@gmail.com>
---
 pkgs/by-name/gr/grafanactl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafanactl/package.nix b/pkgs/by-name/gr/grafanactl/package.nix
index b9ffc1d88c9a..33a4c3959031 100644
--- a/pkgs/by-name/gr/grafanactl/package.nix
+++ b/pkgs/by-name/gr/grafanactl/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafanactl";
-  version = "0.0.6";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "grafanactl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XpXfoD2Ln3YgMl02mEqoP8BIdT9gz45hMclii28D5xQ=";
+    hash = "sha256-OS91QDjiFW7L8Q3RsgsuWwicRc88mzrxWXjaLXOGEDk=";
   };
 
-  vendorHash = "sha256-00FLRrQknuRPwmbkIazpCxRb34IY/OCxi/zgbuzBtWw=";
+  vendorHash = "sha256-raCLaxruyMCx9AaeMS1/MyA3snVUvsoYd7liijdjr0w=";
 
   ldflags = [
     "-X main.version=v${finalAttrs.version}"
