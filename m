From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linode-cli: removed deprecated terminaltables dependency
Date: Sun, 12 Apr 2026 13:46:47 +0000
Message-ID: <509267.patch.bc38febc4227@nixpkgs.nixlore.dev>
In-Reply-To: <509267@nixpkgs.nixlore.dev>
References: <509267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509267/commits/bc38febc42278a4570f08c6f1d2467eddeb6498f
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linode-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/linode-cli/package.nix b/pkgs/by-name/li/linode-cli/package.nix
index 532f4c9cb1d8..dfcc29871575 100644
--- a/pkgs/by-name/li/linode-cli/package.nix
+++ b/pkgs/by-name/li/linode-cli/package.nix
@@ -55,7 +55,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.linode-metadata
     python3Packages.pyyaml
     python3Packages.requests
-    python3Packages.terminaltables
     python3Packages.rich
     python3Packages.openapi3
     python3Packages.packaging
