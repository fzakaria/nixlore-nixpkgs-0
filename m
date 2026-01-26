From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: remove mimame from maintainers
Date: Mon, 26 Jan 2026 11:17:23 +0000
Message-ID: <483946.patch.5f27ad28ea60@nixpkgs.nixlore.dev>
In-Reply-To: <483946@nixpkgs.nixlore.dev>
References: <483946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483946/commits/5f27ad28ea60e2217ca9f0bb629d0e1a95320a43
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 34ee0d635bbf..d231133c3e74 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -160,7 +160,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     mainProgram = "wezterm";
     maintainers = with lib.maintainers; [
-      mimame
       SuperSandro2000
     ];
   };
