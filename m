From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] seadrive-fuse: mark broken due to fuse2 removal
Date: Sun, 25 Oct 2026 14:53:25 +0000
Message-ID: <578828.patch.e5835a96916c@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/e5835a96916ccf428fd5aefbd7326af2355b6561
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seadrive-fuse/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
index afb6879f311d..b31c0b27272f 100644
--- a/pkgs/by-name/se/seadrive-fuse/package.nix
+++ b/pkgs/by-name/se/seadrive-fuse/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    broken = true; # stuck on fuse2
     homepage = "https://github.com/haiwen/seadrive-fuse";
     description = "SeaDrive daemon with FUSE interface";
     changelog = "https://github.com/haiwen/seadrive-fuse/releases/tag/v${finalAttrs.version}";
