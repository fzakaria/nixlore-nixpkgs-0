From: "Nicolas Martinez" <nmartinezv@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix
Date: Tue, 23 Sep 2025 12:18:43 +0000
Message-ID: <445525.patch.1334d619e7c1@nixpkgs.nixlore.dev>
In-Reply-To: <445525@nixpkgs.nixlore.dev>
References: <445525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445525/commits/1334d619e7c117ff2d75315e7325a32c2cfff27c
X-GitHub-Login: themakunga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nchat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
index 6683ee822646..83734753ae98 100644
--- a/pkgs/by-name/nc/nchat/package.nix
+++ b/pkgs/by-name/nc/nchat/package.nix
@@ -15,7 +15,7 @@
 }:
 
 let
-  version = "5.9.15";
+  version = "5.10.15";
 
   src = fetchFromGitHub {
     owner = "d99kris";
