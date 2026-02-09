From: "Eugenio Berretta" <euberdeveloper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpdf: unmark as vulnerable
Date: Mon, 09 Feb 2026 16:41:38 +0000
Message-ID: <488788.patch.6ef062e2a383@nixpkgs.nixlore.dev>
In-Reply-To: <488788@nixpkgs.nixlore.dev>
References: <488788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488788/commits/6ef062e2a383546d94c5bd8af587057c2deda657
X-GitHub-Login: euberdeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed vulnerability CVE-2023-26930, which only applies for xpdf <= 4.04.
---
 pkgs/applications/misc/xpdf/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
index 4130771b851b..6b1cab8958d4 100644
--- a/pkgs/applications/misc/xpdf/default.nix
+++ b/pkgs/applications/misc/xpdf/default.nix
@@ -93,8 +93,5 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ sikmir ];
-    knownVulnerabilities = [
-      "CVE-2023-26930"
-    ];
   };
 }
