From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxfont_2: add xorgproto to propagatedBuildInputs
Date: Tue, 23 Sep 2025 17:38:58 +0000
Message-ID: <445591.patch.88a978dc5bb8@nixpkgs.nixlore.dev>
In-Reply-To: <445591@nixpkgs.nixlore.dev>
References: <445591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445591/commits/88a978dc5bb871107ca4f6fedfeddd572cfc29bb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i forgot it in #436179
---
 pkgs/by-name/li/libxfont_2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxfont_2/package.nix b/pkgs/by-name/li/libxfont_2/package.nix
index 2902d682931f..9f1dbea7359e 100644
--- a/pkgs/by-name/li/libxfont_2/package.nix
+++ b/pkgs/by-name/li/libxfont_2/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  propagatedBuildInputs = [ xorgproto ];
+
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
