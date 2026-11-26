From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-broker: fix patch hash
Date: Thu, 26 Nov 2026 03:48:13 +0000
Message-ID: <593423.patch.84346c959cc7@nixpkgs.nixlore.dev>
In-Reply-To: <593423@nixpkgs.nixlore.dev>
References: <593423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593423/commits/84346c959cc7d54f8846b4704e00e4effafebcb4
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-broker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index 7e60674d5108..3cadc08f59fb 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchpatch {
       name = "musl-sockaddr-cast.patch";
       url = "https://github.com/bus1/dbus-broker/commit/bde3440958114694a20dae6a2e95f1f99e917c2e.patch";
-      hash = "sha256-ajubfQXxaVUwiZsT+F6qKs43oDlGgbF4Ajp74BW1m00=";
+      hash = "sha256-H2DQ7tqQFkEOnSxAtAD0mAOK/6mlIIhabVRUM5voaiw=";
     })
   ];
 
