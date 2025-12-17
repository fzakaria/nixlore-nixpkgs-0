From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] schleuder{,-cli}: remove hexa from maintainers
Date: Wed, 17 Dec 2025 14:48:25 +0000
Message-ID: <471686.patch.82781f4bfcbe@nixpkgs.nixlore.dev>
In-Reply-To: <471686@nixpkgs.nixlore.dev>
References: <471686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471686/commits/82781f4bfcbe4c0b89dd7a38e2dcee414749f554
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schleuder-cli/package.nix | 1 -
 pkgs/by-name/sc/schleuder/package.nix     | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/sc/schleuder-cli/package.nix b/pkgs/by-name/sc/schleuder-cli/package.nix
index 7d799dedd149..c778e3cc917f 100644
--- a/pkgs/by-name/sc/schleuder-cli/package.nix
+++ b/pkgs/by-name/sc/schleuder-cli/package.nix
@@ -30,6 +30,5 @@ bundlerApp {
     homepage = "https://schleuder.org";
     changelog = "https://0xacab.org/schleuder/schleuder-cli/-/blob/main/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ hexa ];
   };
 }
diff --git a/pkgs/by-name/sc/schleuder/package.nix b/pkgs/by-name/sc/schleuder/package.nix
index 9b1110446c4b..26ac51ddeedf 100644
--- a/pkgs/by-name/sc/schleuder/package.nix
+++ b/pkgs/by-name/sc/schleuder/package.nix
@@ -35,6 +35,5 @@ bundlerApp {
     homepage = "https://schleuder.org";
     changelog = "https://0xacab.org/schleuder/schleuder/blob/main/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ hexa ];
   };
 }
