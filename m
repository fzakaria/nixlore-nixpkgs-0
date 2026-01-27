From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] gnunet-gtk: mark as broken
Date: Tue, 27 Jan 2026 22:22:22 +0000
Message-ID: <484551.patch.c12dc98d9988@nixpkgs.nixlore.dev>
In-Reply-To: <484551@nixpkgs.nixlore.dev>
References: <484551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484551/commits/c12dc98d99883835ba74ec345a2f628b2d48c748
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnunet-gtk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnunet-gtk/package.nix b/pkgs/by-name/gn/gnunet-gtk/package.nix
index a174a7b7ee44..75b61bb055e3 100644
--- a/pkgs/by-name/gn/gnunet-gtk/package.nix
+++ b/pkgs/by-name/gn/gnunet-gtk/package.nix
@@ -51,5 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = gnunet.meta // {
     description = "GNUnet GTK User Interface";
     homepage = "https://git.gnunet.org/gnunet-gtk.git";
+    # https://www.gnunet.org/en/news/2025-09-0.25.0.html
+    broken = true;
   };
 })
