From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk2: set meta.problems
Date: Sun, 24 May 2026 19:40:42 +0000
Message-ID: <523738.patch.c34072b2406b@nixpkgs.nixlore.dev>
In-Reply-To: <523738@nixpkgs.nixlore.dev>
References: <523738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523738/commits/c34072b2406b56ae297bec2859ef4b3920830ec3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 3f05469c1afc..161851f4e1e7 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -162,6 +162,10 @@ stdenv.mkDerivation (finalAttrs: {
       proprietary software with GTK without any license fees or royalties.
     '';
     changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
+    problems.removal.message = ''
+      GTK 2 has reached the end of its life and will soon be removed from nixpkgs.
+      More information in tracking issue: https://github.com/NixOS/nixpkgs/issues/410814
+    '';
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [
       raskin
