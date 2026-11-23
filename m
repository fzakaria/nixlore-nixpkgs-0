From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] play-with-mpv: unstable-2021-04-02 -> 0.1.0
Date: Mon, 23 Nov 2026 14:59:27 +0000
Message-ID: <592151.patch.2eae78c2fd22@nixpkgs.nixlore.dev>
In-Reply-To: <592151@nixpkgs.nixlore.dev>
References: <592151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592151/commits/2eae78c2fd22d0ea981ff002dde8c5bf3de58433
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/play-with-mpv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/play-with-mpv/package.nix b/pkgs/by-name/pl/play-with-mpv/package.nix
index 876744d4a914..3a0c39130811 100644
--- a/pkgs/by-name/pl/play-with-mpv/package.nix
+++ b/pkgs/by-name/pl/play-with-mpv/package.nix
@@ -24,7 +24,7 @@ let
 in
 python3Packages.buildPythonApplication {
   pname = "play-with-mpv";
-  version = "unstable-2021-04-02";
+  version = "0.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
