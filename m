From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixbang: remove namePrefix
Date: Wed, 10 Jun 2026 13:40:48 +0000
Message-ID: <530369.patch.0278e352c244@nixpkgs.nixlore.dev>
In-Reply-To: <530369@nixpkgs.nixlore.dev>
References: <530369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530369/commits/0278e352c244ad81c3377f9d9a149a2e8b49941b
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixbang/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
index 9b6610a34b85..b383158e171f 100644
--- a/pkgs/by-name/ni/nixbang/package.nix
+++ b/pkgs/by-name/ni/nixbang/package.nix
@@ -8,7 +8,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nixbang";
   version = "0.1.2";
   pyproject = true;
-  namePrefix = "";
 
   src = fetchFromGitHub {
     owner = "madjar";
