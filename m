From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] radicle-httpd: enable structuredAttrs
Date: Sat, 14 Nov 2026 11:34:39 +0000
Message-ID: <588094.patch.9219134a2af1@nixpkgs.nixlore.dev>
In-Reply-To: <588094@nixpkgs.nixlore.dev>
References: <588094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588094/commits/9219134a2af17da7463ee329b4415f01d5310aaf
X-GitHub-Login: Klipar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79bbd5294602898ba7fd7689eed3bc59550a3fa1)
---
 pkgs/by-name/ra/radicle-httpd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 45bd4863f145..78ce8ed76072 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -17,6 +17,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-httpd";
   version = "0.31.0";
 
+  __structuredAttrs = true;
+
   env.RADICLE_HTTPD_VERSION = finalAttrs.version;
 
   src = fetchFromRadicle {
