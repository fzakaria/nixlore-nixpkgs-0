From: "Jonas Baethke" <jonasb@post.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termdir: fix cargo hash
Date: Wed, 26 Aug 2026 21:09:00 +0000
Message-ID: <556829.patch.968ca00401ee@nixpkgs.nixlore.dev>
In-Reply-To: <556829@nixpkgs.nixlore.dev>
References: <556829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556829/commits/968ca00401eea1ca8581ced255221f53b0cb9c94
X-GitHub-Login: t4ce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termdir/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termdir/package.nix b/pkgs/by-name/te/termdir/package.nix
index 830367eb6e50..c3126f92a8f9 100644
--- a/pkgs/by-name/te/termdir/package.nix
+++ b/pkgs/by-name/te/termdir/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-E6KFkMra90APBF/UoSP3oUWGYE6+5tAaW43PVxB8y20=";
   };
 
-  cargoHash = "sha256-Ah1aNeuVKFaSEaDbF23SSXKuksBwvpcM9GkgHqK2/BA=";
+  cargoHash = "sha256-RGRZ/uMlG8SroXTWss/pq57VBZZcWpHmTNiVKM9+aKI=";
 
   meta = {
     description = "Fast terminal directory explorer";
