From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/szurubooru: change python3.12 to python3
Date: Wed, 23 Jul 2025 18:17:48 +0000
Message-ID: <427826.patch.f07a87c1e56a@nixpkgs.nixlore.dev>
In-Reply-To: <427826@nixpkgs.nixlore.dev>
References: <427826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427826/commits/f07a87c1e56a3b83f65fb5f1a70d038130ee270c
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/szurubooru.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
index 95b1a7ad7e8b..90d4bf1a74ee 100644
--- a/nixos/modules/services/web-apps/szurubooru.nix
+++ b/nixos/modules/services/web-apps/szurubooru.nix
@@ -15,7 +15,7 @@ let
     types
     ;
   format = pkgs.formats.yaml { };
-  python = pkgs.python312;
+  python = pkgs.python3;
 in
 
 {
