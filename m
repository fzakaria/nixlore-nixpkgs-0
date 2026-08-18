From: "Marius Raducan" <marius-catalin.raducan@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update pkgs/by-name/sk/sweet-kde/package.nix
Date: Tue, 18 Aug 2026 21:51:23 +0000
Message-ID: <554080.patch.d9a4d7a3776d@nixpkgs.nixlore.dev>
In-Reply-To: <554080@nixpkgs.nixlore.dev>
References: <554080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554080/commits/d9a4d7a3776df98c29b114522129fafa010fdd5e
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SandaruKasa <SandaruKasa@ya.ru>
---
 pkgs/by-name/sk/sweet-kde/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/sweet-kde/package.nix b/pkgs/by-name/sk/sweet-kde/package.nix
index 371a83a0bf71..bc3456b44c7f 100644
--- a/pkgs/by-name/sk/sweet-kde/package.nix
+++ b/pkgs/by-name/sk/sweet-kde/package.nix
@@ -8,7 +8,8 @@
 stdenvNoCC.mkDerivation {
   pname = "sweet-kde";
   version = "1.0.0";
-
+__structuredAttrs = true;
+strictDeps = true;
   src = fetchFromGitHub {
     owner = "EliverLara";
     repo = "Sweet-kde";
