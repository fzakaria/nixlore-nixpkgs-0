From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] automake: add philiptaron as maintainer
Date: Sat, 07 Nov 2026 16:53:34 +0000
Message-ID: <584572.patch.6468917b1a8a@nixpkgs.nixlore.dev>
In-Reply-To: <584572@nixpkgs.nixlore.dev>
References: <584572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584572/commits/6468917b1a8a316c684af686491622399093b861
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automake/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/automake/package.nix b/pkgs/by-name/au/automake/package.nix
index 097e8eb406f4..72265c99f676 100644
--- a/pkgs/by-name/au/automake/package.nix
+++ b/pkgs/by-name/au/automake/package.nix
@@ -49,5 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
       Standards.  Automake requires the use of Autoconf.
     '';
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ philiptaron ];
   };
 })
