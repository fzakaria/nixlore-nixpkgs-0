From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] me3: use pname instead of name
Date: Mon, 10 Aug 2026 09:19:07 +0000
Message-ID: <551070.patch.640c9493257a@nixpkgs.nixlore.dev>
In-Reply-To: <551070@nixpkgs.nixlore.dev>
References: <551070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551070/commits/640c9493257a329d6fd9e8df6f7c1104d64a183f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/me3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/me3/package.nix b/pkgs/by-name/me/me3/package.nix
index d525a1ea6cd6..ce8a10bd3a91 100644
--- a/pkgs/by-name/me/me3/package.nix
+++ b/pkgs/by-name/me/me3/package.nix
@@ -79,7 +79,7 @@ let
 in
 symlinkJoin {
   inherit version;
-  name = "me3";
+  pname = "me3";
 
   paths = [
     me3-cli
