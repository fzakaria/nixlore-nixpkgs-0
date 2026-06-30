From: "Neila" <neilaspace@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add strictDeps and __structuredAttrs to xmcl package
Date: Tue, 30 Jun 2026 11:41:00 +0000
Message-ID: <537020.patch.802d083eaea5@nixpkgs.nixlore.dev>
In-Reply-To: <537020@nixpkgs.nixlore.dev>
References: <537020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537020/commits/802d083eaea5f77c376281c519c85231e89e0524
X-GitHub-Login: neila-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmcl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xm/xmcl/package.nix b/pkgs/by-name/xm/xmcl/package.nix
index 3d01ea000be4..b8fe32f6aa99 100644
--- a/pkgs/by-name/xm/xmcl/package.nix
+++ b/pkgs/by-name/xm/xmcl/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xmcl";
   version = "0.61.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Voxelum";
     repo = "x-minecraft-launcher";
