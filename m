From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] scipopt-ug: fixup scipVersion
Date: Mon, 04 Aug 2025 23:07:18 +0000
Message-ID: <431050.patch.0399c0b0937d@nixpkgs.nixlore.dev>
In-Reply-To: <431050@nixpkgs.nixlore.dev>
References: <431050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431050/commits/0399c0b0937d12e240daa1ac043f6a618082c776
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-ug/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
index 2d52e294ceb5..1afb8f50b291 100644
--- a/pkgs/by-name/sc/scipopt-ug/package.nix
+++ b/pkgs/by-name/sc/scipopt-ug/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   version = "1.0.0-beta6";
 
   # To correlate scipVersion and version, check: https://scipopt.org/#news
-  scipVersion = "9.2.2";
+  scipVersion = "9.2.3";
 
   # Take the SCIPOptSuite source since no other source exists publicly.
   src = fetchzip {
