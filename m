From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: Add meta.mainProgram
Date: Thu, 24 Jul 2025 16:04:38 +0000
Message-ID: <428102.patch.410752a882c5@nixpkgs.nixlore.dev>
In-Reply-To: <428102@nixpkgs.nixlore.dev>
References: <428102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428102/commits/410752a882c51ad35562eb161625ffbad7c0ceaa
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/nt/ntfy-sh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 17a97a464f87..04bf3d69699b 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -86,6 +86,7 @@ buildGoModule (
         arjan-s
         fpletz
       ];
+      mainProgram = "ntfy";
     };
   }
 )
