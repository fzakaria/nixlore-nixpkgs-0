From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monitoring-plugins: 2.4.0 -> 3.0.3
Date: Fri, 14 Aug 2026 15:43:38 +0000
Message-ID: <552695.patch.91b2b4159bcb@nixpkgs.nixlore.dev>
In-Reply-To: <552695@nixpkgs.nixlore.dev>
References: <552695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552695/commits/91b2b4159bcb6d4e2a880609acc0005d4c29683b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monitoring-plugins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monitoring-plugins/package.nix b/pkgs/by-name/mo/monitoring-plugins/package.nix
index f869775b5a15..c204e5f9f31c 100644
--- a/pkgs/by-name/mo/monitoring-plugins/package.nix
+++ b/pkgs/by-name/mo/monitoring-plugins/package.nix
@@ -38,13 +38,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "monitoring-plugins";
-  version = "2.4.0";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "monitoring-plugins";
     repo = "monitoring-plugins";
     rev = "v${version}";
-    hash = "sha256-T37t0shhC+8k7CN/hIOxsskuuCi0LwQui8xyRTC+pjQ=";
+    hash = "sha256-9c3E6WRCamSbp++ZPKUujV2nsqXnaHK1dIdzBIrKXn8=";
   };
 
   # TODO: Awful hack. Grrr...
