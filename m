From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-cooldown: 0.3.4 -> 0.3.5
Date: Sat, 10 Oct 2026 10:32:46 +0000
Message-ID: <572444.patch.697177498c81@nixpkgs.nixlore.dev>
In-Reply-To: <572444@nixpkgs.nixlore.dev>
References: <572444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572444/commits/697177498c810ca000e540168b6e70f78791d2f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-cooldown/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-cooldown/package.nix b/pkgs/by-name/ca/cargo-cooldown/package.nix
index 0787cd3e02fc..7c26e484a94a 100644
--- a/pkgs/by-name/ca/cargo-cooldown/package.nix
+++ b/pkgs/by-name/ca/cargo-cooldown/package.nix
@@ -7,15 +7,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-cooldown";
-  version = "0.3.4";
+  version = "0.3.5";
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-OpNrly+mSX/cYstewi/IbYOM/H5kQxu4U41Bqtnlu1c=";
+    hash = "sha256-knBFIncQzePHA4ByxJ1f32OemUGRJTpFyW7VPPs7S6M=";
   };
 
-  cargoHash = "sha256-MQUr/twr2vbLgGhPavrVtnBbT4N5O0c2XFwL9+FGdqE=";
+  cargoHash = "sha256-8NzNpnYRxnTDo7AUxEK7zBAoZcktMxM/8EqeiFpfBds=";
 
   # Integration tests and some unit tests require network access (crates.io registry) which breaks
   # in the Nix sandbox.
