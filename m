From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-fluent: 0.4.0-unstable-2024-03-30 -> 0.4.0
Date: Wed, 19 Aug 2026 22:33:02 +0000
Message-ID: <554501.patch.a0822fe5fd37@nixpkgs.nixlore.dev>
In-Reply-To: <554501@nixpkgs.nixlore.dev>
References: <554501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554501/commits/a0822fe5fd37de7492d41d70fe57e0b1525a6a14
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-fluent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-fluent/package.nix b/pkgs/by-name/fc/fcitx5-fluent/package.nix
index 8072c8b25615..885d722fb2b1 100644
--- a/pkgs/by-name/fc/fcitx5-fluent/package.nix
+++ b/pkgs/by-name/fc/fcitx5-fluent/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "fcitx5-fluent";
-  version = "0.4.0-unstable-2024-03-30";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "Reverier-Xu";
