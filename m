From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-desktop: enable structuredAttrs
Date: Mon, 09 Nov 2026 11:32:21 +0000
Message-ID: <585401.patch.a843c275cd58@nixpkgs.nixlore.dev>
In-Reply-To: <585401@nixpkgs.nixlore.dev>
References: <585401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585401/commits/a843c275cd585c0bb16b0b80989e469d336fe1a0
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index 6f0cbed8bf94..f44b0e426beb 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
   version = "0.18.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromRadicle {
     # seed.radicle.dev currently doesn't update its canonical release tags correctly
     seed = "oak.radicle.garden";
