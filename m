From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfetch: 0.3.0 -> 0.3.1
Date: Wed, 02 Dec 2026 14:34:34 +0000
Message-ID: <596638.patch.875cf95b3e48@nixpkgs.nixlore.dev>
In-Reply-To: <596638@nixpkgs.nixlore.dev>
References: <596638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596638/commits/875cf95b3e4881503635fe6cca5301110f001513
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfetch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
index 797597906063..f8391383852a 100644
--- a/pkgs/by-name/ru/rustfetch/package.nix
+++ b/pkgs/by-name/ru/rustfetch/package.nix
@@ -8,15 +8,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfetch";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "lemuray";
     repo = "rustfetch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7+25SYYpOwbJM3UofTjk8hAuDVQ33tUge+2k1oSRvvY=";
+    hash = "sha256-WYUUhdwsxjjv8xFkJHl9ggQDXW0Mo206WNfKPAWmbxc=";
   };
-  cargoHash = "sha256-/D6y6h86V7qUfJqXW6XXTHAyiqwNJAfSQOLHxNfajv8=";
+  cargoHash = "sha256-G3OhpEPLNaFzws4QfA8R3+Yt+rekvrnRQOCXY1Tuggs=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
 
