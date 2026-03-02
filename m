From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ideamaker: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 21:09:14 +0000
Message-ID: <495964.patch.94432b7d32a7@nixpkgs.nixlore.dev>
In-Reply-To: <495964@nixpkgs.nixlore.dev>
References: <495964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495964/commits/94432b7d32a7c47836a1d2a2ea78f8f67f597c52
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index f99e76615b63..3cf22b635dc9 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
       $out/share/mime/packages/ideamaker.xml
 
     install -D usr/share/ideamaker/icons/ideamaker-icon.png \
-      $out/share/pixmaps/ideamaker.png
+      $out/share/icons/hicolor/128x128/apps/ideamaker.png
 
     ln -sf $out/usr/lib/x86_64-linux-gnu/ideamaker/ideamaker $out/bin/ideamaker
 
