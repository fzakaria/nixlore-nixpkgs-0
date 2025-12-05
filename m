From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] virtiofsd: Add changelog
Date: Fri, 05 Dec 2025 14:19:25 +0000
Message-ID: <468117.patch.d1841f8cca8b@nixpkgs.nixlore.dev>
In-Reply-To: <468117@nixpkgs.nixlore.dev>
References: <468117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468117/commits/d1841f8cca8b276d9c49af551b08ca7e8ee37be6
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtiofsd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/virtiofsd/package.nix b/pkgs/by-name/vi/virtiofsd/package.nix
index 06f33d624c67..a9bf7b47ca1e 100644
--- a/pkgs/by-name/vi/virtiofsd/package.nix
+++ b/pkgs/by-name/vi/virtiofsd/package.nix
@@ -46,6 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = with lib; {
     homepage = "https://gitlab.com/virtio-fs/virtiofsd";
+    changelog = "https://gitlab.com/virtio-fs/virtiofsd/-/releases/v${finalAttrs.version}";
     description = "vhost-user virtio-fs device backend written in Rust";
     maintainers = with maintainers; [
       qyliss
