From: "Phileas Lebada" <47661139+clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atuin: add missing upstream default Cargo.toml build features
Date: Sat, 04 Apr 2026 10:20:01 +0000
Message-ID: <506560.patch.44a2dd497a56@nixpkgs.nixlore.dev>
In-Reply-To: <506560@nixpkgs.nixlore.dev>
References: <506560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506560/commits/44a2dd497a562f2048f374ab9fe2d3ceb53250b5
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 2dc6b855210e..1e9db1613a82 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -25,9 +25,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # for distribution builds. List all other default features.
   buildNoDefaultFeatures = true;
   buildFeatures = [
+    "ai"
     "client"
     "clipboard"
     "daemon"
+    "hex"
     "sync"
   ];
 
