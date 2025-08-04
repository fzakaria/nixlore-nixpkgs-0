From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] scipopt-zimpl: fixup scipVersion
Date: Mon, 04 Aug 2025 23:07:19 +0000
Message-ID: <431050.patch.351dccbff5b7@nixpkgs.nixlore.dev>
In-Reply-To: <431050@nixpkgs.nixlore.dev>
References: <431050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431050/commits/351dccbff5b78124e08b062cc45794915f8dc54e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-zimpl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scipopt-zimpl/package.nix b/pkgs/by-name/sc/scipopt-zimpl/package.nix
index 1e1d708a4ab2..ef63e973e232 100644
--- a/pkgs/by-name/sc/scipopt-zimpl/package.nix
+++ b/pkgs/by-name/sc/scipopt-zimpl/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "362";
 
   # To correlate scipVersion and version, check: https://scipopt.org/#news
-  scipVersion = "9.2.2";
+  scipVersion = "9.2.3";
 
   src = fetchFromGitHub {
     owner = "scipopt";
