From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httm: 0.51.0 -> 0.51.1
Date: Mon, 26 Oct 2026 02:35:29 +0000
Message-ID: <579056.patch.8f362a977940@nixpkgs.nixlore.dev>
In-Reply-To: <579056@nixpkgs.nixlore.dev>
References: <579056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579056/commits/8f362a977940e73f22fe175fee6ecced664e8832
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/httm/package.nix b/pkgs/by-name/ht/httm/package.nix
index 616e886d3a7f..aa37b5464efe 100644
--- a/pkgs/by-name/ht/httm/package.nix
+++ b/pkgs/by-name/ht/httm/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "httm";
-  version = "0.51.0";
+  version = "0.51.1";
 
   src = fetchFromGitHub {
     owner = "kimono-koans";
     repo = "httm";
     rev = finalAttrs.version;
-    hash = "sha256-uTQCYEoYj1SySKK+TiIv8P8Pb2SvBkGVZALu6mC0QzM=";
+    hash = "sha256-tyzVidS4xHeTkbZ4inIGOmSGFFBKHwHYcQqZDppl/ss=";
   };
 
-  cargoHash = "sha256-lc8pfH+hUTo/XyWxl7peZgJ1oLkl4gZzcosvOcVIPtk=";
+  cargoHash = "sha256-RWa46WAf/Mlb4UTygpeWbbPkMA3Mkhrv+uwkfeVHeUo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
