From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] radicle-httpd: enable structuredAttrs
Date: Mon, 09 Nov 2026 13:39:42 +0000
Message-ID: <585468.patch.79bbd5294602@nixpkgs.nixlore.dev>
In-Reply-To: <585468@nixpkgs.nixlore.dev>
References: <585468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585468/commits/79bbd5294602898ba7fd7689eed3bc59550a3fa1
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-httpd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index dd72ffec6070..3d8b7ac2ed9f 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -20,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-httpd";
   version = "0.31.0";
 
+  __structuredAttrs = true;
+
   env.RADICLE_HTTPD_VERSION = finalAttrs.version;
 
   src = fetchFromRadicle {
