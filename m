From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polenum: 1.6.1-unstable-2024-07-30 -> 1.7
Date: Fri, 29 Aug 2025 02:29:04 +0000
Message-ID: <438096.patch.2cba9c013c99@nixpkgs.nixlore.dev>
In-Reply-To: <438096@nixpkgs.nixlore.dev>
References: <438096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438096/commits/2cba9c013c995e2991f7669fb095a501803810ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polenum/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/polenum/package.nix b/pkgs/by-name/po/polenum/package.nix
index a4443f02e2de..a732b2a6765d 100644
--- a/pkgs/by-name/po/polenum/package.nix
+++ b/pkgs/by-name/po/polenum/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "polenum";
-  version = "1.6.1-unstable-2024-07-30";
+  version = "1.7";
   format = "other";
 
   src = fetchFromGitHub {
