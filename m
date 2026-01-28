From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resnap: 2.5.2 -> 2.5.3
Date: Wed, 28 Jan 2026 20:20:14 +0000
Message-ID: <484847.patch.55358e9f62cb@nixpkgs.nixlore.dev>
In-Reply-To: <484847@nixpkgs.nixlore.dev>
References: <484847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484847/commits/55358e9f62cb2b6f469cd5d3229672bde271004c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resnap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
index a276cc4bca2a..26f8dd967d9c 100644
--- a/pkgs/by-name/re/resnap/package.nix
+++ b/pkgs/by-name/re/resnap/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "resnap";
-  version = "2.5.2";
+  version = "2.5.3";
 
   src = fetchFromGitHub {
     owner = "cloudsftp";
     repo = "resnap";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-thVyf1gTDPLQVtZKoWL7SGiWI++ICWqmF/Ar57I3WP8=";
+    hash = "sha256-Uw7lRQv+NKSJzb29MIr6ki5BvLpetKHdeudHtyQnc4A=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
