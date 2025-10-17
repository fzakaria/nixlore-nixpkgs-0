From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zerobin: fix homepage url
Date: Fri, 17 Oct 2025 06:33:49 +0000
Message-ID: <452837.patch.b8e57005680e@nixpkgs.nixlore.dev>
In-Reply-To: <452837@nixpkgs.nixlore.dev>
References: <452837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452837/commits/b8e57005680e08a09d69c658652300896f20b311
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream README notes that the project authors have sold the domain, and
it has been bought by scammers hosting a malicious website.
---
 pkgs/by-name/ze/zerobin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zerobin/package.nix b/pkgs/by-name/ze/zerobin/package.nix
index 679aa4ce5e44..c54975f967f0 100644
--- a/pkgs/by-name/ze/zerobin/package.nix
+++ b/pkgs/by-name/ze/zerobin/package.nix
@@ -62,7 +62,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Client side encrypted pastebin";
-    homepage = "https://0bin.net/";
+    homepage = "https://github.com/Tygs/0bin";
     license = licenses.wtfpl;
     platforms = platforms.all;
     maintainers = with maintainers; [ julm ];
