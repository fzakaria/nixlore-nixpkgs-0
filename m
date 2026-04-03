From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zam-plugins: 4.4 -> 4.5
Date: Fri, 03 Apr 2026 03:43:58 +0000
Message-ID: <506193.patch.fbfc03835b20@nixpkgs.nixlore.dev>
In-Reply-To: <506193@nixpkgs.nixlore.dev>
References: <506193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506193/commits/fbfc03835b200fd0fc42c8d3d9432f8cf6378efb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zam-plugins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zam-plugins/package.nix b/pkgs/by-name/za/zam-plugins/package.nix
index c6fbe41a826e..67cff96c16de 100644
--- a/pkgs/by-name/za/zam-plugins/package.nix
+++ b/pkgs/by-name/za/zam-plugins/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zam-plugins";
-  version = "4.4";
+  version = "4.5";
 
   src = fetchFromGitHub {
     owner = "zamaudio";
     repo = "zam-plugins";
     tag = finalAttrs.version;
-    hash = "sha256-pjnhDavKnyQjPF4nUO+j1J+Qtw8yIYMY9A5zBMb4zFU=";
+    hash = "sha256-2f6DKYsviOCK4oYHOZvriHCbylJRoo9gYDJbKgLHoT0=";
     fetchSubmodules = true;
   };
 
