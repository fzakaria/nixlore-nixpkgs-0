From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnucash: add ryand56 as maintainer
Date: Tue, 29 Jul 2025 09:24:27 +0000
Message-ID: <429305.patch.917e4407ad27@nixpkgs.nixlore.dev>
In-Reply-To: <429305@nixpkgs.nixlore.dev>
References: <429305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429305/commits/917e4407ad273383f18b36efb1ef45e2f1f4b0a6
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 8ec1abdfce7b..e48743dd7211 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -203,6 +203,7 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
       nevivurn
+      ryand56
     ];
     platforms = platforms.unix;
     mainProgram = "gnucash";
