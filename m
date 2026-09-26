From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] beluga: fix homepage
Date: Sat, 26 Sep 2026 10:25:03 +0000
Message-ID: <567137.patch.5680a6606c0c@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/5680a6606c0c2cb8bf0c3ca71be7b1fee32d0818
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beluga/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beluga/package.nix b/pkgs/by-name/be/beluga/package.nix
index dfe20947eee6..21ac435dd64b 100644
--- a/pkgs/by-name/be/beluga/package.nix
+++ b/pkgs/by-name/be/beluga/package.nix
@@ -36,7 +36,7 @@ ocamlPackages.buildDunePackage rec {
 
   meta = {
     description = "Functional language for reasoning about formal systems";
-    homepage = "https://complogic.cs.mcgill.ca/beluga";
+    homepage = "https://github.com/Beluga-lang/Beluga";
     changelog = "https://github.com/Beluga-lang/Beluga/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.bcdarwin ];
