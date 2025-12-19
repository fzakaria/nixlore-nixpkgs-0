From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gallia: update dependencies
Date: Fri, 19 Dec 2025 10:33:04 +0000
Message-ID: <472347.patch.a2cd7f0eece1@nixpkgs.nixlore.dev>
In-Reply-To: <472347@nixpkgs.nixlore.dev>
References: <472347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472347/commits/a2cd7f0eece14e9f1fb3f09e9593d7ba6dd40f1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gallia/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ga/gallia/package.nix b/pkgs/by-name/ga/gallia/package.nix
index d4b47e5b9571..39970c1fb5b2 100644
--- a/pkgs/by-name/ga/gallia/package.nix
+++ b/pkgs/by-name/ga/gallia/package.nix
@@ -32,7 +32,6 @@ python3.pkgs.buildPythonApplication rec {
     argcomplete
     boltons
     construct
-    more-itertools
     platformdirs
     pydantic
     tabulate
