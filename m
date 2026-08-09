From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hey-mail: Remove dependency on GTK2
Date: Sun, 09 Aug 2026 13:59:19 +0000
Message-ID: <550798.patch.67cc88c0c8ff@nixpkgs.nixlore.dev>
In-Reply-To: <550798@nixpkgs.nixlore.dev>
References: <550798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550798/commits/67cc88c0c8ff657fd8b689e2dc3f59d4ad3cd0d8
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hey-mail/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 26c2a482e23d..8dfd0a83eafe 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -14,7 +14,6 @@
   libvpx,
   libxslt,
   libnotify,
-  libappindicator-gtk2,
   libappindicator-gtk3,
   libxkbcommon,
   libGL,
@@ -58,7 +57,6 @@ let
     libvpx
     libxslt
     libnotify
-    libappindicator-gtk2
     libappindicator-gtk3
     libxkbcommon
     libGL
