From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvme-rs: enable __structuredAttrs
Date: Thu, 15 Oct 2026 05:23:27 +0000
Message-ID: <574254.patch.e32dbf8a1f1f@nixpkgs.nixlore.dev>
In-Reply-To: <574254@nixpkgs.nixlore.dev>
References: <574254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574254/commits/e32dbf8a1f1fe05e9c8c65544a9a11588fab4315
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvme-rs/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nv/nvme-rs/package.nix b/pkgs/by-name/nv/nvme-rs/package.nix
index 8c5729cb4cc9..dad7746f5c54 100644
--- a/pkgs/by-name/nv/nvme-rs/package.nix
+++ b/pkgs/by-name/nv/nvme-rs/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
@@ -13,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nvme-rs";
   version = "0.2.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "liberodark";
     repo = "nvme-rs";
