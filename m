From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsoup_3: add .meta.changelog
Date: Tue, 24 Feb 2026 07:06:27 +0000
Message-ID: <493578.patch.b19e8c0a82fb@nixpkgs.nixlore.dev>
In-Reply-To: <493578@nixpkgs.nixlore.dev>
References: <493578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493578/commits/b19e8c0a82fb87e23c3634c2fb33194d151258ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, this will simplify reviewing automatic update PRs.

(cherry picked from commit 53d5b5cbcde5aa30ab05c651b9c9bbe6007c8b23)
---
 pkgs/development/libraries/libsoup/3.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index dd544a843201..82bff765c649 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -126,6 +126,7 @@ stdenv.mkDerivation rec {
     description = "HTTP client/server library for GNOME";
     homepage = "https://gitlab.gnome.org/GNOME/libsoup";
     license = lib.licenses.lgpl2Plus;
+    changelog = "https://gitlab.gnome.org/GNOME/libsoup/-/blob/${version}/NEWS";
     inherit (glib.meta) maintainers platforms teams;
   };
 }
