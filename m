From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/59] kio-extras-kf5: disable libkexiv2
Date: Sat, 02 Aug 2025 07:02:07 +0000
Message-ID: <430298.patch.bf4dc80af9bf@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/bf4dc80af9bf6cfcf07fa91b9efdb72a7c588938
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be dropped.
---
 pkgs/kde/misc/kio-extras-kf5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
index 886ae1a62777..623eb89a127b 100644
--- a/pkgs/kde/misc/kio-extras-kf5/default.nix
+++ b/pkgs/kde/misc/kio-extras-kf5/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     kguiaddons
     ki18n
     kio
-    libkexiv2
+    # libkexiv2
     phonon
     solid
     syntax-highlighting
