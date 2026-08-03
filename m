From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uiua-unstable: 0.19.0-dev.4 -> 0.19.0-rc.1
Date: Mon, 03 Aug 2026 14:16:40 +0000
Message-ID: <548834.patch.f5334047f84f@nixpkgs.nixlore.dev>
In-Reply-To: <548834@nixpkgs.nixlore.dev>
References: <548834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548834/commits/f5334047f84f9aebd23a7995fee593553c01377f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index 53444c259903..bddbdc88ef0a 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,8 +1,8 @@
 rec {
-  version = "0.19.0-dev.4";
+  version = "0.19.0-rc.1";
   tag = version;
-  hash = "sha256-Df/d6dCYXRG8uWVTpLR3I8llS1ujT3QFnx5TCZSxf+0=";
-  cargoHash = "sha256-cXD780n7qI8baDYyOdJvFBvXV2qCTiutgLc19+ewHnk=";
+  hash = "sha256-xN154QH0CxPaoAN8oa5jj3G/wBRQgdBmYYnv0qMjShs=";
+  cargoHash = "sha256-lC3hm6cdd7IyjjsGvXX39JAqVfA6SEkV0kEnXL83sC4=";
   updateScript = ./update-unstable.sh;
   patches = [ ./0001-no-network-test.patch ];
 }
