From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] plasma-overdose-kde-theme: fix version date
Date: Fri, 07 Aug 2026 01:26:57 +0000
Message-ID: <550063.patch.45bd243045ac@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/45bd243045ac6c611626fed5e24534b6f82f926a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Notify-ctrl/Plasma-Overdose/commit/d8bf078b4819885d590db27cd1d25d8f4f08fe4c was made at 2022-03-30
---
 pkgs/by-name/pl/plasma-overdose-kde-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plasma-overdose-kde-theme/package.nix b/pkgs/by-name/pl/plasma-overdose-kde-theme/package.nix
index 70f52d1a5e2a..d9fa40de0498 100644
--- a/pkgs/by-name/pl/plasma-overdose-kde-theme/package.nix
+++ b/pkgs/by-name/pl/plasma-overdose-kde-theme/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "plasma-overdose-kde-theme";
-  version = "0-unstable-2022-05-30";
+  version = "0-unstable-2022-03-30";
 
   src = fetchFromGitHub {
     owner = "Notify-ctrl";
