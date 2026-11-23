From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skopeo: 1.25.1 -> 1.25.2
Date: Mon, 23 Nov 2026 02:19:59 +0000
Message-ID: <591942.patch.0e4c9b1c614b@nixpkgs.nixlore.dev>
In-Reply-To: <591942@nixpkgs.nixlore.dev>
References: <591942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591942/commits/0e4c9b1c614b28d353f0cb34e9be8fa664fa6e16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skopeo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skopeo/package.nix b/pkgs/by-name/sk/skopeo/package.nix
index b06d494ab987..6801e6ca4352 100644
--- a/pkgs/by-name/sk/skopeo/package.nix
+++ b/pkgs/by-name/sk/skopeo/package.nix
@@ -19,7 +19,7 @@
 
 buildGoModule rec {
   pname = "skopeo";
-  version = "1.25.1";
+  version = "1.25.2";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "podman-container-tools";
     repo = "skopeo";
-    hash = "sha256-NR8XW81BmcKQvvLIMLGFVHJLVYV03SPGo4BTjXH7E1U=";
+    hash = "sha256-Q8TGnkAP18QESgEn85pLjI6rec6lRM4kxY4KlSeEHXs=";
   };
 
   outputs = [
