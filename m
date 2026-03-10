From: "Mica" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/sh/shinestacker/package.nix
Date: Tue, 10 Mar 2026 01:33:32 +0000
Message-ID: <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
In-Reply-To: <498415@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415/commits/4362d838ed026198d943e469076443d20fbabaf8
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/sh/shinestacker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shinestacker/package.nix b/pkgs/by-name/sh/shinestacker/package.nix
index b6a8c94e1db3..d2a75dd17e5b 100644
--- a/pkgs/by-name/sh/shinestacker/package.nix
+++ b/pkgs/by-name/sh/shinestacker/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python314.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "shinestacker";
   version = "1.16.2";
   pyproject = true;
