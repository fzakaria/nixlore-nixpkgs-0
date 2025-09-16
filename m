From: "Nahum Shalman" <nahamu+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metal-cli: remove nshalman as maintainer
Date: Tue, 16 Sep 2025 14:03:31 +0000
Message-ID: <443446.patch.9ae041d530bb@nixpkgs.nixlore.dev>
In-Reply-To: <443446@nixpkgs.nixlore.dev>
References: <443446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443446/commits/9ae041d530bbefcf890a765c6ec9ecb645d65a2f
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metal-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/metal-cli/package.nix b/pkgs/by-name/me/metal-cli/package.nix
index 3f1e570e567d..745ae5120cda 100644
--- a/pkgs/by-name/me/metal-cli/package.nix
+++ b/pkgs/by-name/me/metal-cli/package.nix
@@ -50,7 +50,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       Br1ght0ne
-      nshalman
       teutat3s
     ];
     mainProgram = "metal";
