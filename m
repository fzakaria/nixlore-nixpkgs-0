From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] basalt-monado: 0-unstable-2024-06-21 -> 0-unstable-2025-09-25
Date: Tue, 07 Oct 2025 17:42:52 +0000
Message-ID: <449581.patch.bf226618f327@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/bf226618f327bcbcf42a3d7cddd1b77777ecead5
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bumping to new unstable rev for CMake 4 compat

CMake 4 compat tracking issue: #445447
---
 pkgs/by-name/ba/basalt-monado/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
index 7abb156858fa..9df8831d84da 100644
--- a/pkgs/by-name/ba/basalt-monado/package.nix
+++ b/pkgs/by-name/ba/basalt-monado/package.nix
@@ -27,14 +27,14 @@
 }:
 stdenv.mkDerivation {
   pname = "basalt-monado";
-  version = "0-unstable-2024-06-21";
+  version = "0-unstable-2025-09-25";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mateosss";
     repo = "basalt";
-    rev = "385c161f35720df3a6c606054565f9d49a1c5787";
-    hash = "sha256-+2/pc2OWDwE04xPcfHL5GGyhQ1ZTN6o7cCNAilDgd2Y=";
+    rev = "5337898271f5c2ce523258e93e80fd870130be31";
+    hash = "sha256-IoXZlXyOc5y9aSHBU3WCNhHi4L9xzHmbv6VMEvX2ZeE=";
     fetchSubmodules = true;
   };
 
