From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doh-proxy-rust: 0.10.0 -> 0.11.1
Date: Sun, 01 Nov 2026 21:07:41 +0000
Message-ID: <581936.patch.5c49f67066b7@nixpkgs.nixlore.dev>
In-Reply-To: <581936@nixpkgs.nixlore.dev>
References: <581936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581936/commits/5c49f67066b73c35146a99b60d1d6d2fa9c671b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doh-proxy-rust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/doh-proxy-rust/package.nix b/pkgs/by-name/do/doh-proxy-rust/package.nix
index e30144bedae7..0c2137a723a7 100644
--- a/pkgs/by-name/do/doh-proxy-rust/package.nix
+++ b/pkgs/by-name/do/doh-proxy-rust/package.nix
@@ -9,15 +9,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "doh-proxy-rust";
-  version = "0.10.0";
+  version = "0.11.1";
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     crateName = "doh-proxy";
-    hash = "sha256-dRff1YWDqSf9naRkwPAX5GeLYIwlUD481+/TWnsM/p4=";
+    hash = "sha256-f2C0Tq/qcOtJ72eekNj9LBgDoEjLKGjK1U7VxZo4Wq8=";
   };
 
-  cargoHash = "sha256-YtcfOr7RseVRTgyQq43tQ8GWhLpOW2pQeReCBD+Ez6c=";
+  cargoHash = "sha256-BJqD1bsMJMPZvMNKVAbYoApt3zBGKyEfQGqoeAJI+0w=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
