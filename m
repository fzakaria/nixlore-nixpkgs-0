From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.thumbfast: 0-unstable-2025-02-04 -> 0-unstable-2026-06-28
Date: Mon, 13 Jul 2026 13:56:32 +0000
Message-ID: <541459.patch.b3257fd89a3e@nixpkgs.nixlore.dev>
In-Reply-To: <541459@nixpkgs.nixlore.dev>
References: <541459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541459/commits/b3257fd89a3ef8dfb4222c1df4076f1639f4cc0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/thumbfast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/thumbfast.nix b/pkgs/by-name/mp/mpv/scripts/thumbfast.nix
index 5dd0fc8c673c..3166faf04e7c 100644
--- a/pkgs/by-name/mp/mpv/scripts/thumbfast.nix
+++ b/pkgs/by-name/mp/mpv/scripts/thumbfast.nix
@@ -8,13 +8,13 @@
 
 buildLua {
   pname = "mpv-thumbfast";
-  version = "0-unstable-2025-02-04";
+  version = "0-unstable-2026-06-28";
 
   src = fetchFromGitHub {
     owner = "po5";
     repo = "thumbfast";
-    rev = "9deb0733c4e36938cf90e42ddfb7a19a8b2f4641";
-    hash = "sha256-avG1CRBrs0UM4HcFMUVAQyOtcIFkZ/H+PbjZJKU7o2A=";
+    rev = "0f711de3138c9bd6718209d819ac54022c23ded2";
+    hash = "sha256-LVeEtzOMVSgBqN9z6VQLZnxXfrOUoQPOWazVXmj3ZFY=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
