From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyradio: add maintainer magicquark
Date: Fri, 23 Jan 2026 11:01:24 +0000
Message-ID: <483032.patch.a8c3dc2af03f@nixpkgs.nixlore.dev>
In-Reply-To: <483032@nixpkgs.nixlore.dev>
References: <483032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483032/commits/a8c3dc2af03fd83a49acbef3d838789cd06950df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 290d265a0e4ecedc3b308f09c5e07fc31d193d5b)
---
 pkgs/by-name/py/pyradio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/py/pyradio/package.nix b/pkgs/by-name/py/pyradio/package.nix
index 25565d952022..beee04e59f13 100644
--- a/pkgs/by-name/py/pyradio/package.nix
+++ b/pkgs/by-name/py/pyradio/package.nix
@@ -54,6 +54,7 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       contrun
+      magicquark
       yayayayaka
     ];
   };
