From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.home-assistant-chip-wheels: don't depend google-cloud-storage
Date: Tue, 11 Nov 2025 22:09:33 +0000
Message-ID: <460785.patch.b3eeac346ca4@nixpkgs.nixlore.dev>
In-Reply-To: <460785@nixpkgs.nixlore.dev>
References: <460785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460785/commits/b3eeac346ca4db7e8466c18de9bb6679720aa7e2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/home-assistant-chip-wheels/default.nix       | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 58168c0a329c..f616d0bb7d86 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -18,7 +18,6 @@
   glib,
   gn,
   googleapis-common-protos,
-  google-cloud-storage,
   ipython,
   jinja2,
   json5,
@@ -222,7 +221,6 @@ stdenv.mkDerivation rec {
         debugpy
         diskcache
         googleapis-common-protos
-        google-cloud-storage
         ipython
         jinja2
         json5
