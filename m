From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conky: 1.25.5 -> 1.26.3
Date: Fri, 20 Nov 2026 00:54:40 +0000
Message-ID: <590686.patch.00c559635150@nixpkgs.nixlore.dev>
In-Reply-To: <590686@nixpkgs.nixlore.dev>
References: <590686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590686/commits/00c559635150eb853354f137f74af1c11fdf7e96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conky/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/conky/package.nix b/pkgs/by-name/co/conky/package.nix
index 6a835504d3ee..effcd0eabbcd 100644
--- a/pkgs/by-name/co/conky/package.nix
+++ b/pkgs/by-name/co/conky/package.nix
@@ -96,13 +96,13 @@ assert extrasSupport -> python3 != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "conky";
-  version = "1.25.5";
+  version = "1.26.3";
 
   src = fetchFromGitHub {
     owner = "brndnmtthws";
     repo = "conky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hcALqCI5rJyDgbbYXw3ndzr3smKktvHmj2s8ubYAbkI=";
+    hash = "sha256-21HqfgGMQv+HgZ+f4ebRiqaaYKTzR+JivZw7zozlkns=";
   };
 
   # pkg-config doesn't detect wayland-scanner in cross-compilation for some reason
