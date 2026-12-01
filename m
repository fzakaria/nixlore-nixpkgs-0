From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] peergos: add jdannenberg as maintainer
Date: Tue, 01 Dec 2026 13:46:24 +0000
Message-ID: <596115.patch.f21cd4d09b6c@nixpkgs.nixlore.dev>
In-Reply-To: <596115@nixpkgs.nixlore.dev>
References: <596115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596115/commits/f21cd4d09b6c22bb686076b358825c437c4ac74d
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peergos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index eadbf511ccba..9062f0115751 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -98,6 +98,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       raspher
       christoph-heiss
+      jdannenberg
     ];
     platforms = lib.platforms.all;
   };
