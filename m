From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ion: add redox team as a teams that maintains
Date: Tue, 30 Dec 2025 05:48:38 +0000
Message-ID: <475235.patch.e7c537469afa@nixpkgs.nixlore.dev>
In-Reply-To: <475235@nixpkgs.nixlore.dev>
References: <475235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475235/commits/e7c537469afa261da648151b29e6ce7913d306cf
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ion/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/io/ion/package.nix b/pkgs/by-name/io/ion/package.nix
index 01e3dbf217cd..c266e5d08166 100644
--- a/pkgs/by-name/io/ion/package.nix
+++ b/pkgs/by-name/io/ion/package.nix
@@ -36,5 +36,6 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ dywedir ];
     mainProgram = "ion";
     platforms = lib.platforms.unix;
+    teams = [ lib.teams.redox ];
   };
 }
