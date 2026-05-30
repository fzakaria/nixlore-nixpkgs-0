From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams/python: drop natsukium
Date: Sat, 30 May 2026 10:03:56 +0000
Message-ID: <525897.patch.cc683f249d23@nixpkgs.nixlore.dev>
In-Reply-To: <525897@nixpkgs.nixlore.dev>
References: <525897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525897/commits/cc683f249d23b2f3fac4fcb443d7481b24d2781a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No active interpreter or core package set maintenance for over a year.

(cherry picked from commit 2687ff42d8ed3d75de623f8c65e27df14fe37da2)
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
