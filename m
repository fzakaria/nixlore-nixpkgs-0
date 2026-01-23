From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kondo: 0.8 -> 0.9
Date: Fri, 23 Jan 2026 07:38:21 +0000
Message-ID: <482956.patch.abf870e458fa@nixpkgs.nixlore.dev>
In-Reply-To: <482956@nixpkgs.nixlore.dev>
References: <482956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482956/commits/abf870e458fa68bcc72812e152c2f8fdf955da5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kondo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kondo/package.nix b/pkgs/by-name/ko/kondo/package.nix
index 221139176a1a..c0f75d702ea1 100644
--- a/pkgs/by-name/ko/kondo/package.nix
+++ b/pkgs/by-name/ko/kondo/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "kondo";
-  version = "0.8";
+  version = "0.9";
 
   src = fetchFromGitHub {
     owner = "tbillington";
     repo = "kondo";
     rev = "v${version}";
-    hash = "sha256-OqOmOujnyLTqwzNvLWudQi+xa5v37JTtyUXaItnpnfs=";
+    hash = "sha256-lbj1usgwfp7IiCNPtmHSHvX3ARGY5UpJYT89U3+kTuk=";
   };
 
-  cargoHash = "sha256-jmN7mtQ3CXfyeYrYD+JBE6ppln8+VJRBzygmczo8M04=";
+  cargoHash = "sha256-IrUUAz4XEw3rxj8SuWMvBZu9pzCxOm5NZfiWp8i8MMo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
