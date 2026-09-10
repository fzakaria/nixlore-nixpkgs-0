From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-docker: add license
Date: Thu, 10 Sep 2026 23:22:51 +0000
Message-ID: <562024.patch.235e07a79fa8@nixpkgs.nixlore.dev>
In-Reply-To: <562024@nixpkgs.nixlore.dev>
References: <562024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562024/commits/235e07a79fa83d927c659891dce4aa024ff0db23
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/nix-prefetch-docker.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/nix-prefetch-docker.nix b/pkgs/build-support/docker/nix-prefetch-docker.nix
index 1199fabccefa..d04eb6b609ac 100644
--- a/pkgs/build-support/docker/nix-prefetch-docker.nix
+++ b/pkgs/build-support/docker/nix-prefetch-docker.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation {
     mainProgram = "nix-prefetch-docker";
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
   };
 }
