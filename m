From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] nixos/tests/lemmy: remove meta.teams
Date: Sat, 07 Nov 2026 17:48:40 +0000
Message-ID: <584605.patch.4bb04438bbb2@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/4bb04438bbb245b6a4d089c0b1725c756bec52be
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: meta.teams is not supported in NixOS tests on release-26.05
---
 nixos/tests/lemmy.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/lemmy.nix b/nixos/tests/lemmy.nix
index 475aee3e2890..8269dbe12592 100644
--- a/nixos/tests/lemmy.nix
+++ b/nixos/tests/lemmy.nix
@@ -11,7 +11,6 @@ in
       mightyiam
       lucasew
     ];
-    teams = [ lib.teams.ngi ];
   };
 
   nodes = {
