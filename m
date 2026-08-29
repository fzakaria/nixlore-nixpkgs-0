From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsa-udev-rules: fix invalid unstable version scheme
Date: Sat, 29 Aug 2026 18:29:56 +0000
Message-ID: <557779.patch.a5ff75bf08b7@nixpkgs.nixlore.dev>
In-Reply-To: <557779@nixpkgs.nixlore.dev>
References: <557779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557779/commits/a5ff75bf08b7b74e233cc9cc5f5c98bce6fbd68e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/zs/zsa-udev-rules/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsa-udev-rules/package.nix b/pkgs/by-name/zs/zsa-udev-rules/package.nix
index d1dd0ca9b1dd..f3714be817b6 100644
--- a/pkgs/by-name/zs/zsa-udev-rules/package.nix
+++ b/pkgs/by-name/zs/zsa-udev-rules/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "zsa-udev-rules";
-  version = "unstable-2023-11-30";
+  version = "2.1.3-unstable-2023-11-30";
 
   src = fetchFromGitHub {
     owner = "zsa";
