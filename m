From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vm-curator: 1.4.0 -> 1.5.0
Date: Tue, 13 Oct 2026 17:06:00 +0000
Message-ID: <573690.patch.f9fe815b56ed@nixpkgs.nixlore.dev>
In-Reply-To: <573690@nixpkgs.nixlore.dev>
References: <573690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573690/commits/f9fe815b56ed37114e0f8828374a2f1e401e11ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vm-curator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vm/vm-curator/package.nix b/pkgs/by-name/vm/vm-curator/package.nix
index 53353c0d9e00..6f879e5d9347 100644
--- a/pkgs/by-name/vm/vm-curator/package.nix
+++ b/pkgs/by-name/vm/vm-curator/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vm-curator";
-  version = "1.4.0";
+  version = "1.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mroboff";
     repo = "vm-curator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W0UsPEsUQfAfnQ6rkgBX1L23Fr2iPQ1Z7la9yzKl1ZA=";
+    hash = "sha256-Yy2G8QKeqSy9BPuCK2mN9DvJhWXP2goEit+/d3ilMKM=";
   };
 
-  cargoHash = "sha256-Z3jT9nz4ezGI36dZla+43NVTS7KP2Yzgk9McukVsLtg=";
+  cargoHash = "sha256-hTytwrh3QmDa/nZDMIggWElymJvYt75S893/buXlkfU=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ udev ];
