From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] top-level: seafile returns
Date: Sun, 24 May 2026 00:15:20 +0000
Message-ID: <523494.patch.8b977bc82c5d@nixpkgs.nixlore.dev>
In-Reply-To: <523494@nixpkgs.nixlore.dev>
References: <523494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523494/commits/8b977bc82c5d3ce1b5ae427d2dddc41c1b8b44df
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/top-level/aliases.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1c703c876936..e52ca2605cbe 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2371,9 +2371,7 @@ mapAliases {
   SDL_compat = sdl12-compat; # Added 2026-05-19
   SDL_Pango = throw "'SDL_Pango' has been removed as it is unused and unmaintained both upstream and in Nixpkgs."; # Added 2026-09-06
   sdnotify-wrapper = skawarePackages.sdnotify-wrapper;
-  seafile-server = throw "'seafile-server' has been removed as it is unmaintained"; # Added 2025-08-21
-  seahub = throw "'seahub' has been removed as it is unmaintained"; # Added 2025-08-21
-  secretspec-ffi = libsecretspec; # Added 2026-09-23
+  # seafile-server and seahub were re-added for Seafile 13.0 in pkgs/by-name/se/
   securefs = throw "'securefs' has been removed as it depends on fuse2"; # Added 2026-05-05
   semantik = throw "'semantik' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   semiphemeral = throw "'semiphemeral' has been removed as it is archived upstream"; # Added 2025-11-06
