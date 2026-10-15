From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-webm: 0-unstable-2026-09-14 -> 0-unstable-2026-10-04
Date: Thu, 15 Oct 2026 00:27:28 +0000
Message-ID: <574203.patch.b41d7a9f85ca@nixpkgs.nixlore.dev>
In-Reply-To: <574203@nixpkgs.nixlore.dev>
References: <574203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574203/commits/b41d7a9f85ca17f323bf2a2bdae248fdcf0da231
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/mpv-webm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
index 80565492125b..82233672ec97 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
@@ -8,13 +8,13 @@
 
 buildLua {
   pname = "mpv-webm";
-  version = "0-unstable-2026-09-14";
+  version = "0-unstable-2026-10-04";
 
   src = fetchFromGitHub {
     owner = "ekisu";
     repo = "mpv-webm";
-    rev = "395a5835909df26b556b4e929498d93f95638270";
-    hash = "sha256-hWX7RySnvzVBz3d/MnJuex4ZJ7Z/RnyNIAr2YaecmqY=";
+    rev = "3d5dd61468a152b4f9c6a22d671573aef8d865ff";
+    hash = "sha256-b1s/8jli4QMOlVe6+lbu3N3qcFMqkWoGJvljl6zmLxs=";
   };
   passthru.updateScript = unstableGitUpdater {
     # only "latest" tag pointing at HEAD
