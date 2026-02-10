From: "picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esphome: add picnoir to maintainers
Date: Tue, 10 Feb 2026 23:46:53 +0000
Message-ID: <489250.patch.125d3f23d59d@nixpkgs.nixlore.dev>
In-Reply-To: <489250@nixpkgs.nixlore.dev>
References: <489250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489250/commits/125d3f23d59d28b50f3da195a7418887623cbcde
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index baac2ab34142..7ebd1f1e8acf 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -195,6 +195,7 @@ python.pkgs.buildPythonApplication rec {
     ];
     maintainers = with lib.maintainers; [
       hexa
+      picnoir
       thanegill
     ];
     mainProgram = "esphome";
