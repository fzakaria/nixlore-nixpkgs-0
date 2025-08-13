From: "Andrei Hava" <andrei.hava@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cloudflare-warp: remove devpikachu as a maintainer
Date: Wed, 13 Aug 2025 17:07:08 +0000
Message-ID: <433439.patch.d036417492d6@nixpkgs.nixlore.dev>
In-Reply-To: <433439@nixpkgs.nixlore.dev>
References: <433439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433439/commits/d036417492d64b27970fe268726ed3ae21591ba9
X-GitHub-Login: devpikachu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index 01414529df10..e31cb4c5a24e 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -151,7 +151,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     mainProgram = "warp-cli";
     maintainers = with maintainers; [
-      devpikachu
       marcusramberg
     ];
     platforms = [
