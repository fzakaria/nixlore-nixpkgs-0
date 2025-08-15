From: "Ratakor" <ratakor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pmount: add maintainer ratakor
Date: Fri, 15 Aug 2025 00:10:36 +0000
Message-ID: <433847.patch.73642e9827ff@nixpkgs.nixlore.dev>
In-Reply-To: <433847@nixpkgs.nixlore.dev>
References: <433847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433847/commits/73642e9827ffe1a3b0bdef0a36de432d0a885561
X-GitHub-Login: Ratakor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmount/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pm/pmount/package.nix b/pkgs/by-name/pm/pmount/package.nix
index dcef177fad42..1521fedf4237 100644
--- a/pkgs/by-name/pm/pmount/package.nix
+++ b/pkgs/by-name/pm/pmount/package.nix
@@ -81,5 +81,6 @@ stdenv.mkDerivation rec {
     description = "Mount removable devices as normal user";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ratakor ];
   };
 }
