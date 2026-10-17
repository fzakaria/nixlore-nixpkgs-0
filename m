From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/49] countryguess: remove redundant __structuredAttrs
Date: Sat, 17 Oct 2026 12:31:54 +0000
Message-ID: <575230.patch.2380a5fc1657@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/2380a5fc165738ba5b5e590aaa8562c4d37eb933
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/countryguess/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/countryguess/package.nix b/pkgs/by-name/co/countryguess/package.nix
index 2e16f204d1ef..19366a21f90a 100644
--- a/pkgs/by-name/co/countryguess/package.nix
+++ b/pkgs/by-name/co/countryguess/package.nix
@@ -20,8 +20,6 @@ python3Packages.buildPythonApplication {
     hash = "sha256-OaCHrUvUKvdTNophi9qpGMzAIDcKfRJ9o5DkT1PrwDc=";
   };
 
-  __structuredAttrs = true;
-
   dependencies = with python3Packages; [
     art
     colorama
