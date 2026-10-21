From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitritter: set build type to release
Date: Wed, 21 Oct 2026 20:20:24 +0000
Message-ID: <576987.patch.97e80b376854@nixpkgs.nixlore.dev>
In-Reply-To: <576987@nixpkgs.nixlore.dev>
References: <576987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576987/commits/97e80b376854041e51334265994f46eae6b18b61
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitritter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bi/bitritter/package.nix b/pkgs/by-name/bi/bitritter/package.nix
index b76b4806f4a1..fe86efd5d202 100644
--- a/pkgs/by-name/bi/bitritter/package.nix
+++ b/pkgs/by-name/bi/bitritter/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
   ];
 
+  mesonBuildType = "release";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
