From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: fix composerVendor hash
Date: Wed, 31 Dec 2025 14:01:56 +0000
Message-ID: <475610.patch.2cd3a813aa65@nixpkgs.nixlore.dev>
In-Reply-To: <475610@nixpkgs.nixlore.dev>
References: <475610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475610/commits/2cd3a813aa65aa1dc6eeefb07b2fb0fdc81d5918
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-OYQsgwbxsXsOM+sn0mJcABtyXVQAKBa6/ghfbZR1jX4= -> sha256-lCDBz0+VUTlvH371WRCPBh8NFWn6BTVS6BPMQM621dE=
---
 pkgs/by-name/li/librenms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index b64650b23675..9b25dbf09364 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -36,7 +36,7 @@ phpPackage.buildComposerProject2 rec {
     hash = "sha256-SzDSeWTnsXy274H2mkGIHOsW26EoL7aony7Xcb+e+h4=";
   };
 
-  vendorHash = "sha256-OYQsgwbxsXsOM+sn0mJcABtyXVQAKBa6/ghfbZR1jX4=";
+  vendorHash = "sha256-lCDBz0+VUTlvH371WRCPBh8NFWn6BTVS6BPMQM621dE=";
 
   php = phpPackage;
 
