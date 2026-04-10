From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] giff: Add __structuredAttrs = true
Date: Fri, 10 Apr 2026 15:15:36 +0000
Message-ID: <508644.patch.360eba2432fa@nixpkgs.nixlore.dev>
In-Reply-To: <508644@nixpkgs.nixlore.dev>
References: <508644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508644/commits/360eba2432facbef26fdc6e350cc68317cd8e483
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/giff/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/giff/package.nix b/pkgs/by-name/gi/giff/package.nix
index 6202ef31e93d..54254eef0f3f 100644
--- a/pkgs/by-name/gi/giff/package.nix
+++ b/pkgs/by-name/gi/giff/package.nix
@@ -7,6 +7,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "giff";
   version = "1.2.0";
 
