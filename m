From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/39] webdev: remove redundant strictDeps / structuredAttrs
Date: Sun, 13 Sep 2026 16:11:00 +0000
Message-ID: <562933.patch.0cee14c1710d@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/0cee14c1710d55920bc7ca009c0e4a07c74c9b07
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webdev/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
index cec9d4ca6edb..249923ca674a 100644
--- a/pkgs/by-name/we/webdev/package.nix
+++ b/pkgs/by-name/we/webdev/package.nix
@@ -11,9 +11,6 @@ buildDartApplication (finalAttrs: {
   pname = "webdev";
   version = "3.8.1";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "dart-lang";
     repo = "webdev";
