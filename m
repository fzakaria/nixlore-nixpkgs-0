From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] davinci-resolve: add cafkafk as maintainer
Date: Wed, 08 Apr 2026 19:22:47 +0000
Message-ID: <508039.patch.1afc66bbf65e@nixpkgs.nixlore.dev>
In-Reply-To: <508039@nixpkgs.nixlore.dev>
References: <508039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508039/commits/1afc66bbf65e910e8b248c9d1898ac323fffc611
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <ces@fem.gg>
---
 pkgs/by-name/da/davinci-resolve/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 34d4946bf860..ca2402d4e1ed 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -455,6 +455,7 @@ buildFHSEnv {
       amarshall
       XBagon
       toXel
+      cafkafk
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
