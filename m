From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-volume: 4.0.0 -> 4.1.0
Date: Mon, 09 Nov 2026 22:47:50 +0000
Message-ID: <585750.patch.d50bee1a97a3@nixpkgs.nixlore.dev>
In-Reply-To: <585750@nixpkgs.nixlore.dev>
References: <585750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585750/commits/d50bee1a97a32e65edf670bdc18cba6d64a11db8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-volume/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/i3/i3-volume/package.nix b/pkgs/by-name/i3/i3-volume/package.nix
index 030e0d5ce517..6460bf7011e2 100644
--- a/pkgs/by-name/i3/i3-volume/package.nix
+++ b/pkgs/by-name/i3/i3-volume/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "i3-volume";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "hastinbe";
     repo = "i3-volume";
     rev = "v${version}";
-    hash = "sha256-IuJK03qW/WIK1K2gWJu3V1mVJM1wJx4IAcNKUBxtXf0=";
+    hash = "sha256-PWK26eWl2FDytglCUz/b9dXNOZzO51ci+W0qlfJc4Q8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
