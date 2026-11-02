From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticity: 26.2.0 -> 26.2.4
Date: Mon, 02 Nov 2026 06:50:21 +0000
Message-ID: <582109.patch.57d3b290e49c@nixpkgs.nixlore.dev>
In-Reply-To: <582109@nixpkgs.nixlore.dev>
References: <582109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582109/commits/57d3b290e49c52498c6eaeb3342379e66d4454ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 9a43866ef371..a88f09c11ec0 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -41,11 +41,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "plasticity";
-  version = "26.2.0";
+  version = "26.2.4";
 
   src = fetchurl {
     url = "https://github.com/nkallen/plasticity/releases/download/v${version}/Plasticity-${version}-1.x86_64.rpm";
-    hash = "sha256-jJ5ZQAycuMCKN9JaNfEIUXuv2o5fN861YTvmnUDASKk=";
+    hash = "sha256-P47QGKW+RTbVN+ZJy8njx8Q2mJirZ0WFzFe3zGqoDv4=";
   };
 
   passthru.updateScript = ./update.sh;
