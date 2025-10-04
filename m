From: "unixpariah" <100892812+unixpariah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pince: fix hash mismatch
Date: Sat, 04 Oct 2025 15:40:12 +0000
Message-ID: <448563.patch.a92e663e2353@nixpkgs.nixlore.dev>
In-Reply-To: <448563@nixpkgs.nixlore.dev>
References: <448563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448563/commits/a92e663e235332f83845e9ef0722958f5155b2b0
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pince/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
index e2a7a02cb221..3f10c697d500 100644
--- a/pkgs/by-name/pi/pince/package.nix
+++ b/pkgs/by-name/pi/pince/package.nix
@@ -45,7 +45,7 @@ let
 
     cargoPatches = [ ./libptrscan-add-cargo-lock.patch ];
 
-    cargoHash = "sha256-uMMAAwA28/q5E0SHdqrktLYbdfzIpwjrbH1JRZISl3w=";
+    cargoHash = "sha256-YhpiOvODsyVnh6ukEVcQwAF3eYT/DbZmtq5+MIcJrtY=";
 
     cargoBuildFlags = [ "-p libptrscan" ];
 
