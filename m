From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] uutils-procps: use workspace
Date: Wed, 18 Feb 2026 05:53:44 +0000
Message-ID: <491641.patch.c691f66cafcb@nixpkgs.nixlore.dev>
In-Reply-To: <491641@nixpkgs.nixlore.dev>
References: <491641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491641/commits/c691f66cafcbdf59091304f53118f6090fc65fdf
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-procps/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
index 1b8d9dbf5843..a4674f314fe7 100644
--- a/pkgs/by-name/uu/uutils-procps/package.nix
+++ b/pkgs/by-name/uu/uutils-procps/package.nix
@@ -21,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-QWz6Hr3nuE4ZIMM81pR4K2bjefWV5mlnu/HYcHDwToE=";
 
+  cargoBuildFlags = [ "--workspace" ];
+
   nativeBuildInputs = [
     pkg-config
     writableTmpDirAsHomeHook
