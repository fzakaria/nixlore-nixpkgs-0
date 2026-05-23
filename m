From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams/python: drop natsukium
Date: Sat, 23 May 2026 16:12:19 +0000
Message-ID: <523402.patch.2687ff42d8ed@nixpkgs.nixlore.dev>
In-Reply-To: <523402@nixpkgs.nixlore.dev>
References: <523402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523402/commits/2687ff42d8ed3d75de623f8c65e27df14fe37da2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No active interpreter or core package set maintenance for over a year.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index a62d6279a230..d48fc406b57a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -662,7 +662,6 @@ with lib.maintainers;
   python = {
     members = [
       hexa
-      natsukium
     ];
     scope = "Maintain the Python interpreter and related packages.";
     shortName = "Python";
