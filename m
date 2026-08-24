From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wraith: 1.4.10-unstable-2024-03-19 -> 1.4.10
Date: Mon, 24 Aug 2026 20:43:16 +0000
Message-ID: <556201.patch.d0fc197e9753@nixpkgs.nixlore.dev>
In-Reply-To: <556201@nixpkgs.nixlore.dev>
References: <556201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556201/commits/d0fc197e97532361cc0776bf28780f7cdfde5e96
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wraith/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wr/wraith/package.nix b/pkgs/by-name/wr/wraith/package.nix
index 272feea652f5..f8d5186bad7b 100644
--- a/pkgs/by-name/wr/wraith/package.nix
+++ b/pkgs/by-name/wr/wraith/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wraith";
-  version = "1.4.10-unstable-2024-03-19";
+  version = "1.4.10";
 
   src = fetchFromGitHub {
     owner = "wraith";
