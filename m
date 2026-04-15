From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-desktop: add ncfavier as maintainer
Date: Wed, 15 Apr 2026 21:18:20 +0000
Message-ID: <510420.patch.1b4d73b41ef5@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420/commits/1b4d73b41ef5d18bdba39285b97b15693aed18e7
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 4a7f699d69d6..38ba6d738a67 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -347,6 +347,7 @@ stdenv.mkDerivation (finalAttrs: {
       iamanaws
       marcin-serwin
       teutat3s
+      ncfavier
     ];
     mainProgram = "signal-desktop";
     platforms = [
