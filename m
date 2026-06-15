From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: add mdaniels5757 as co-maintainer
Date: Mon, 15 Jun 2026 06:06:23 +0000
Message-ID: <531892.patch.2a5d6667c25a@nixpkgs.nixlore.dev>
In-Reply-To: <531892@nixpkgs.nixlore.dev>
References: <531892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531892/commits/2a5d6667c25a241333e6524f64b67e60569fc74b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93ac663ae2ac31b38607f44d2c89f6b3139dd0f6)
---
 pkgs/by-name/di/diffoscope/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 20e30df4e5ea..b65d2d1e07b4 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -344,6 +344,7 @@ python.pkgs.buildPythonApplication rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       danielfullmer
+      mdaniels5757
       raitobezarius
     ];
     platforms = lib.platforms.unix;
