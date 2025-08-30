From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] penelope: 0.12.4-unstable-2024-10-21 -> 0.14.8
Date: Sat, 30 Aug 2025 22:12:11 +0000
Message-ID: <438734.patch.d8054da127dc@nixpkgs.nixlore.dev>
In-Reply-To: <438734@nixpkgs.nixlore.dev>
References: <438734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438734/commits/d8054da127dcac31dabd19daa5d4259878cdd588
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/penelope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/penelope/package.nix b/pkgs/by-name/pe/penelope/package.nix
index 6df9ef4da757..ce4a8a42cf6d 100644
--- a/pkgs/by-name/pe/penelope/package.nix
+++ b/pkgs/by-name/pe/penelope/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "penelope";
-  version = "0.12.4-unstable-2024-10-21";
+  version = "0.14.8";
   pyproject = true;
 
   src = fetchFromGitHub {
