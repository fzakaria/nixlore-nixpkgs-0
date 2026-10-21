From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa-gl-headers: enable strictDeps
Date: Wed, 21 Oct 2026 21:23:46 +0000
Message-ID: <577024.patch.c3af409807c2@nixpkgs.nixlore.dev>
In-Reply-To: <577024@nixpkgs.nixlore.dev>
References: <577024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577024/commits/c3af409807c222ebda8de1cc76ec8ac997cafc4f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/headers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/mesa/headers.nix b/pkgs/development/libraries/mesa/headers.nix
index 5c8fd735197e..230ca2685e1a 100644
--- a/pkgs/development/libraries/mesa/headers.nix
+++ b/pkgs/development/libraries/mesa/headers.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-UlI+6OMUj5F6uVAw+Mg2wOZrjfdRq73d1qufaXVI/go";
   };
 
+  strictDeps = true;
+
   dontBuild = true;
 
   installPhase = ''
