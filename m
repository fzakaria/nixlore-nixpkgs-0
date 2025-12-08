From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Get rid of unnecessary chmod.
Date: Mon, 08 Dec 2025 06:01:13 +0000
Message-ID: <468885.patch.282b3fa3faaf@nixpkgs.nixlore.dev>
In-Reply-To: <468885@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885/commits/282b3fa3faaf15100a6da7578e2b1872828fa262
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandbox/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
index 4ff20c195d87..9f146a6e2c45 100644
--- a/pkgs/by-name/co/commandbox/package.nix
+++ b/pkgs/by-name/co/commandbox/package.nix
@@ -27,7 +27,6 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
 
     install -Dm755 box $out/bin/box
-    chmod +x $out/bin/box
 
     # Ensure a JRE is in PATH; CommandBox requires Java 8+,
     # and docs recommend Java 11 with preliminary support for 17+. :contentReference[oaicite:2]{index=2}
