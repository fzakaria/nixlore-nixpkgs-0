From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msr-tools: 1.3-unstable-2022-08-05 -> msr-tools-1.3
Date: Tue, 18 Aug 2026 14:44:02 +0000
Message-ID: <553952.patch.a55e7a783f4c@nixpkgs.nixlore.dev>
In-Reply-To: <553952@nixpkgs.nixlore.dev>
References: <553952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553952/commits/a55e7a783f4cfe17d5e4c410f75cd23e86baf3d3
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msr-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ms/msr-tools/package.nix b/pkgs/by-name/ms/msr-tools/package.nix
index a6d8e40a9fd9..14c98358e892 100644
--- a/pkgs/by-name/ms/msr-tools/package.nix
+++ b/pkgs/by-name/ms/msr-tools/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "msr-tools";
-  version = "1.3-unstable-2022-08-05";
+  version = "msr-tools-1.3";
 
   src = fetchFromGitHub {
     owner = "intel";
