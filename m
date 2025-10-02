From: "joyfulcat" <121145249+joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update pkgs/applications/networking/browsers/waterfox/default.nix
Date: Thu, 02 Oct 2025 23:43:29 +0000
Message-ID: <448095.patch.ef9c9bcb449f@nixpkgs.nixlore.dev>
In-Reply-To: <448095@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095/commits/ef9c9bcb449fc82e451eea3a05c9feab92cff09c
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/applications/networking/browsers/waterfox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/waterfox/default.nix b/pkgs/applications/networking/browsers/waterfox/default.nix
index f2addda64c6c..08507e1ce1c4 100644
--- a/pkgs/applications/networking/browsers/waterfox/default.nix
+++ b/pkgs/applications/networking/browsers/waterfox/default.nix
@@ -130,8 +130,8 @@ stdenv.mkDerivation rec {
     pciutils # Added here
   ];
 
-  dontBuild = true;
   dontConfigure = true;
+  dontBuild = true;
 
   installPhase = ''
     runHook preInstall
