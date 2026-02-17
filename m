From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stretchly: 1.19.0 -> 1.20.0
Date: Tue, 17 Feb 2026 16:09:51 +0000
Message-ID: <491429.patch.42a9e7dcdfc9@nixpkgs.nixlore.dev>
In-Reply-To: <491429@nixpkgs.nixlore.dev>
References: <491429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491429/commits/42a9e7dcdfc9a1630572378c1cafa435431771d8
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/hovancik/stretchly/releases/tag/v1.20.0
---
 pkgs/by-name/st/stretchly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stretchly/package.nix b/pkgs/by-name/st/stretchly/package.nix
index f30de9d30191..ddd2c9bab978 100644
--- a/pkgs/by-name/st/stretchly/package.nix
+++ b/pkgs/by-name/st/stretchly/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stretchly";
-  version = "1.19.0";
+  version = "1.20.0";
 
   src = fetchurl {
     url = "https://github.com/hovancik/stretchly/releases/download/v${finalAttrs.version}/stretchly-${finalAttrs.version}.tar.xz";
-    hash = "sha256-llcKbzlqGMxwrqH1qvQo4fHxO0C1itVZ5wlkwL1IOOU=";
+    hash = "sha256-TOAsz1SQlc9tCuGKQY/dAgyzs3cLL96VmOwTOOGdkNQ=";
   };
 
   icon = fetchurl {
