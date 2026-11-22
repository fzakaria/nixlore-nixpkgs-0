From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsh: 1.7.0 -> 1.10.1
Date: Sun, 22 Nov 2026 05:44:50 +0000
Message-ID: <591601.patch.c5d7249fd93b@nixpkgs.nixlore.dev>
In-Reply-To: <591601@nixpkgs.nixlore.dev>
References: <591601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591601/commits/c5d7249fd93b85914c535c586389cb9c4f387e4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lsh/package.nix b/pkgs/by-name/ls/lsh/package.nix
index 2e69e5167dbc..a7535b72d60a 100644
--- a/pkgs/by-name/ls/lsh/package.nix
+++ b/pkgs/by-name/ls/lsh/package.nix
@@ -5,14 +5,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lsh";
-  version = "1.7.0";
+  version = "1.10.1";
   src = fetchFromGitHub {
     owner = "latitudesh";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-e+YIl5FjXsDDNUut1cUmQMsL9DPynT/t8rxy3AFpZy4=";
+    sha256 = "sha256-m3qOhWmhdgsrS/L7RnSiM4dHOKbd7V4iK/zb/JCx35o=";
   };
-  vendorHash = "sha256-btjvNJ8WuMPzriA1Z1xB64kAvOjoVuzksIbqSLD1ahg=";
+  vendorHash = "sha256-hAwtH+PDF4GouSjv9yHyElEU4nqdGKdCRmcHVDXLh9Y=";
   subPackages = [ "." ];
   meta = {
     changelog = "https://github.com/latitudesh/cli/releases/tag/v${finalAttrs.version}";
