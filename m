From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron: remove unused argument 'substitute'
Date: Thu, 26 Nov 2026 22:58:30 +0000
Message-ID: <593895.patch.6808b573818b@nixpkgs.nixlore.dev>
In-Reply-To: <593895@nixpkgs.nixlore.dev>
References: <593895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593895/commits/6808b573818b9ce6ed197c3bbf2d463e91ccd338
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 853ad01075a9..515b32d68d6d 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -12,7 +12,6 @@
   yarn-berry_4,
   unzip,
   writers,
-  substitute,
 
   libnotify,
   libpulseaudio,
