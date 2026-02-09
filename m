From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencsg: 1.8.1 -> 1.8.2
Date: Mon, 09 Feb 2026 02:06:13 +0000
Message-ID: <488553.patch.0ac5c990633c@nixpkgs.nixlore.dev>
In-Reply-To: <488553@nixpkgs.nixlore.dev>
References: <488553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488553/commits/0ac5c990633c6d90754f88a8ef257bc44ab53cbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencsg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencsg/package.nix b/pkgs/by-name/op/opencsg/package.nix
index 134d6af97caf..e4eda4c6604c 100644
--- a/pkgs/by-name/op/opencsg/package.nix
+++ b/pkgs/by-name/op/opencsg/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencsg";
-  version = "1.8.1";
+  version = "1.8.2";
 
   src = fetchurl {
     url = "http://www.opencsg.org/OpenCSG-${finalAttrs.version}.tar.gz";
-    hash = "sha256-r8wASontO8R4qeS6ObIPPVibJOI+J1tzg/kaWQ1NV8U=";
+    hash = "sha256-WsXfc7GtM0DdZwX/kOAJ8alGu5U2whwiY6b5dCZWZMA=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./opencsgexample.patch ];
