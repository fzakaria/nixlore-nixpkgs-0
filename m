From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] toxvpn: fix version date
Date: Fri, 07 Aug 2026 01:26:27 +0000
Message-ID: <550063.patch.e788986ce904@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/e788986ce9042a84611cfe0f05055eb027fcb5dd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cleverca22/toxvpn/commit/c727451eb871b43855b825ff93dc48fa0d3320b6 was made at 2023-10-28
---
 pkgs/by-name/to/toxvpn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toxvpn/package.nix b/pkgs/by-name/to/toxvpn/package.nix
index 922f55df6d12..6a361ec2e859 100644
--- a/pkgs/by-name/to/toxvpn/package.nix
+++ b/pkgs/by-name/to/toxvpn/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "toxvpn";
-  version = "0-unstable-2024-08-21";
+  version = "0-unstable-2023-10-28";
 
   src = fetchFromGitHub {
     owner = "cleverca22";
