From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fleet: add orbit subpackage
Date: Tue, 07 Apr 2026 00:17:29 +0000
Message-ID: <507430.patch.444c7a2b474c@nixpkgs.nixlore.dev>
In-Reply-To: <507430@nixpkgs.nixlore.dev>
References: <507430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507430/commits/444c7a2b474c41e08fd89ecd26234f87cbbcf1f8
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some deployments require the use of the orbit executable.
---
 pkgs/by-name/fl/fleet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 5cf0a91d3c99..47cc5518719b 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -58,6 +58,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [
     "cmd/fleet"
+    "orbit/cmd/orbit"
   ];
 
   ldflags = [
