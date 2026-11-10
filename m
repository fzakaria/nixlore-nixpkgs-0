From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skopeo: 1.24.1 -> 1.25.1
Date: Tue, 10 Nov 2026 19:22:42 +0000
Message-ID: <586335.patch.d50b863bb483@nixpkgs.nixlore.dev>
In-Reply-To: <586335@nixpkgs.nixlore.dev>
References: <586335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586335/commits/d50b863bb48320cbb044d33f3729c603fae48bd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skopeo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skopeo/package.nix b/pkgs/by-name/sk/skopeo/package.nix
index 5758cd8d54db..b06d494ab987 100644
--- a/pkgs/by-name/sk/skopeo/package.nix
+++ b/pkgs/by-name/sk/skopeo/package.nix
@@ -19,7 +19,7 @@
 
 buildGoModule rec {
   pname = "skopeo";
-  version = "1.24.1";
+  version = "1.25.1";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "podman-container-tools";
     repo = "skopeo";
-    hash = "sha256-jLKbo6+xgHaMkMimbGIni5iZcVyeMF8wHTI594UkHQI=";
+    hash = "sha256-NR8XW81BmcKQvvLIMLGFVHJLVYV03SPGo4BTjXH7E1U=";
   };
 
   outputs = [
