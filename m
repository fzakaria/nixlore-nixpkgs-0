From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] radicle-httpd: enable structuredAttrs
Date: Wed, 11 Nov 2026 09:16:12 +0000
Message-ID: <586630.patch.9219134a2af1@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/9219134a2af17da7463ee329b4415f01d5310aaf
X-GitHub-Login: Peronia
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
