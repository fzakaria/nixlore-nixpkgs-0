From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atmos: 1.235.0 -> 1.235.1
Date: Mon, 07 Dec 2026 03:14:40 +0000
Message-ID: <598571.patch.ca22b28e5412@nixpkgs.nixlore.dev>
In-Reply-To: <598571@nixpkgs.nixlore.dev>
References: <598571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598571/commits/ca22b28e54122cb5c9563ec7c800333e34281263
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atmos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index d4daa7e91603..a3669fb6a61a 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "atmos";
-  version = "1.235.0";
+  version = "1.235.1";
 
   src = fetchFromGitHub {
     owner = "cloudposse";
     repo = "atmos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u5Vl6v0xFd/MrBS+2Jw5mbUGAXFGPdVaD8JmEn3f1js=";
+    hash = "sha256-Hfbueq85+ArRbWkt9zWdZl2S8wCUnnrP0wHbvfhRqag=";
   };
 
   vendorHash = "sha256-GBgLhRKTJdRtfdxZCKAcT0IUSjRHQKh//l5j7qe/kL8=";
