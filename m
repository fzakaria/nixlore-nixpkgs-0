From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] open-sans: fix homepage
Date: Sat, 26 Sep 2026 10:26:38 +0000
Message-ID: <567139.patch.786238304d3f@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/786238304d3f62def2e6564bf361a23293039aa6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-sans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-sans/package.nix b/pkgs/by-name/op/open-sans/package.nix
index 2c76c42b6e9c..aaa348263d4b 100644
--- a/pkgs/by-name/op/open-sans/package.nix
+++ b/pkgs/by-name/op/open-sans/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation {
       Open Sans is a humanist sans serif typeface designed by Steve Matteson,
       Type Director of Ascender Corp.
     '';
-    homepage = "https://www.opensans.com";
+    homepage = "https://salsa.debian.org/fonts-team/fonts-open-sans";
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
     teams = [ lib.teams.pantheon ];
