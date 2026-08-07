From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] remarkable-mouse: fix version date
Date: Fri, 07 Aug 2026 01:26:14 +0000
Message-ID: <550063.patch.40d1f51509bf@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/40d1f51509bfefbe8cd91620c0cd9a165209568b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Evidlo/remarkable_mouse/commit/05142ef37a8b3f9e350156a14c2dec6844ed0ea8 was made at 2025-02-23
---
 pkgs/by-name/re/remarkable-mouse/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/remarkable-mouse/package.nix b/pkgs/by-name/re/remarkable-mouse/package.nix
index f446cac8c610..c9c95cc6be1a 100644
--- a/pkgs/by-name/re/remarkable-mouse/package.nix
+++ b/pkgs/by-name/re/remarkable-mouse/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "remarkable-mouse";
-  version = "unstable-2024-02-23";
+  version = "unstable-2025-02-23";
 
   src = fetchFromGitHub {
     owner = "Evidlo";
