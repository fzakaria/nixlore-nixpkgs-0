From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] safeeyes: add lykos153 as maintainer
Date: Mon, 23 Nov 2026 21:28:25 +0000
Message-ID: <592273.patch.fa030fc5947e@nixpkgs.nixlore.dev>
In-Reply-To: <592273@nixpkgs.nixlore.dev>
References: <592273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592273/commits/fa030fc5947e6e717eb7a7ffbd9fb6746fd25dc6
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safeeyes/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/safeeyes/package.nix b/pkgs/by-name/sa/safeeyes/package.nix
index 28b5ef300fe6..df0556d46c72 100644
--- a/pkgs/by-name/sa/safeeyes/package.nix
+++ b/pkgs/by-name/sa/safeeyes/package.nix
@@ -94,5 +94,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     mainProgram = "safeeyes";
+    maintainers = with lib.maintainers; [ lykos153 ];
   };
 })
