From: "Philipp Reiter" <79789337+preiter93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Enable strictDeps
Date: Sun, 06 Dec 2026 16:20:12 +0000
Message-ID: <598363.patch.36de48982387@nixpkgs.nixlore.dev>
In-Reply-To: <598363@nixpkgs.nixlore.dev>
References: <598363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598363/commits/36de48982387d4bf7594dcd787b5e76923f9a364
X-GitHub-Login: preiter93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/wireman/package.nix b/pkgs/by-name/wi/wireman/package.nix
index 467f55197f7c..33816c284ad6 100644
--- a/pkgs/by-name/wi/wireman/package.nix
+++ b/pkgs/by-name/wi/wireman/package.nix
@@ -10,6 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.6.0";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "preiter93";
