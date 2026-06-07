From: "0xSA7" <salehdiaaahmed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordlists: set pname and version
Date: Sun, 07 Jun 2026 11:54:14 +0000
Message-ID: <529112.patch.54d51ba9a1f6@nixpkgs.nixlore.dev>
In-Reply-To: <529112@nixpkgs.nixlore.dev>
References: <529112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529112/commits/54d51ba9a1f667df5e903201724352c7f6962dcd
X-GitHub-Login: 0xSA7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordlists/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
index 39a02fe14f0a..b4fa7702c572 100644
--- a/pkgs/by-name/wo/wordlists/package.nix
+++ b/pkgs/by-name/wo/wordlists/package.nix
@@ -38,7 +38,8 @@ let
 
 in
 symlinkJoin {
-  name = "wordlists";
+  pname = "wordlists";
+  version = lib.trivial.release;
 
   paths = [
     wordlistsCollection
