From: "indium114" <156162907+indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mindustry: add indium114 as maintainer
Date: Wed, 29 Jul 2026 10:58:55 +0000
Message-ID: <547051.patch.28ade83defed@nixpkgs.nixlore.dev>
In-Reply-To: <547051@nixpkgs.nixlore.dev>
References: <547051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547051/commits/28ade83defedba012311d419981ac2c5846a5daf
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 3424bfb6afbb..4de711216c10 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -260,6 +260,7 @@ stdenv.mkDerivation {
       chkno
       fgaz
       thekostins
+      indium114
     ];
     platforms = lib.platforms.all;
     # TODO alsa-lib is linux-only, figure out what dependencies are required on Darwin
