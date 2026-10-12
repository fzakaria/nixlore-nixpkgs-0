From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kio-snapshot: 1.0.0 -> 1.1.0
Date: Mon, 12 Oct 2026 18:44:30 +0000
Message-ID: <573310.patch.52c3117e2c60@nixpkgs.nixlore.dev>
In-Reply-To: <573310@nixpkgs.nixlore.dev>
References: <573310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573310/commits/52c3117e2c6019f9e2fcd672b56eac3b2aa923f8
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kio-snapshot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/kio-snapshot/default.nix b/pkgs/kde/misc/kio-snapshot/default.nix
index 888f25fcf298..d2ae0f22a293 100644
--- a/pkgs/kde/misc/kio-snapshot/default.nix
+++ b/pkgs/kde/misc/kio-snapshot/default.nix
@@ -7,11 +7,11 @@
 }:
 mkKdeDerivation rec {
   pname = "kio-snapshot";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/kio-snapshot/kio-snapshot-${version}.tar.xz";
-    hash = "sha256-RxPQxgsYa+8LwPmSCTyLriRz03gIro1zF5qyVxzop9I=";
+    hash = "sha256-xWpBzBZGAxR04cjIDJckcdVf/6rQN+Nsp86/EoMDGUc=";
   };
 
   extraNativeBuildInputs = [ pkg-config ];
