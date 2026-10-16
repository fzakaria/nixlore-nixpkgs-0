From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poedit: 3.9.1 -> 3.10
Date: Fri, 16 Oct 2026 19:37:20 +0000
Message-ID: <574949.patch.2f9aad19965f@nixpkgs.nixlore.dev>
In-Reply-To: <574949@nixpkgs.nixlore.dev>
References: <574949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574949/commits/2f9aad19965f7d1e10059af47459a901700fb8a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poedit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poedit/package.nix b/pkgs/by-name/po/poedit/package.nix
index 5f9a5099267f..1ae55cf6a1eb 100644
--- a/pkgs/by-name/po/poedit/package.nix
+++ b/pkgs/by-name/po/poedit/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "poedit";
-  version = "3.9.1";
+  version = "3.10";
 
   src = fetchFromGitHub {
     owner = "vslavik";
     repo = "poedit";
     rev = "v${finalAttrs.version}-oss";
-    hash = "sha256-WLXIPvAMJd8zkx1r4XMzjl+NZDpB6WHVSksx6oz1AiA=";
+    hash = "sha256-I5JwyXNQJSxz6Q9dumev53TM6nv/clYtjOjW8fHA+dk=";
   };
 
   nativeBuildInputs = [
