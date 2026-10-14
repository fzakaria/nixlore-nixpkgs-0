From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvme-rs: 0.2.2 -> 0.2.3
Date: Wed, 14 Oct 2026 14:33:02 +0000
Message-ID: <574022.patch.87a1c8e4c5fa@nixpkgs.nixlore.dev>
In-Reply-To: <574022@nixpkgs.nixlore.dev>
References: <574022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574022/commits/87a1c8e4c5fa66833b3088dd2c4b57ca882038f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvme-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nv/nvme-rs/package.nix b/pkgs/by-name/nv/nvme-rs/package.nix
index cbbd92d86998..8c5729cb4cc9 100644
--- a/pkgs/by-name/nv/nvme-rs/package.nix
+++ b/pkgs/by-name/nv/nvme-rs/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nvme-rs";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "liberodark";
     repo = "nvme-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-leD7Y3QdpppaY98QbTw98QDJBAlL3rDnuuqNR8OIXqQ=";
+    hash = "sha256-I6OB1l0YC+4l7udIPSryXPlPD9vS9FO5pV3MMZ+pWXc=";
   };
 
-  cargoHash = "sha256-D1pgXq+eCiKE9CamdocmNmXIqkzpFkXGifABzCv7bv8=";
+  cargoHash = "sha256-Ra3NmfDkQQs+Z7itjBNBNlybZl0/ldNAp6Xq8Ct47bc=";
 
   nativeBuildInputs = [
     pkg-config
