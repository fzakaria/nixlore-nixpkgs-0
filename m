From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zerobin: fix homepage url
Date: Fri, 17 Oct 2025 18:20:23 +0000
Message-ID: <453004.patch.ff0872712f81@nixpkgs.nixlore.dev>
In-Reply-To: <453004@nixpkgs.nixlore.dev>
References: <453004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453004/commits/ff0872712f8184c5d30b564e6a9362362a72b3c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream README notes that the project authors have sold the domain, and
it has been bought by scammers hosting a malicious website.

(cherry picked from commit b8e57005680e08a09d69c658652300896f20b311)
---
 pkgs/by-name/ze/zerobin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zerobin/package.nix b/pkgs/by-name/ze/zerobin/package.nix
index 5a826ccec891..69e0b9d5c7cd 100644
--- a/pkgs/by-name/ze/zerobin/package.nix
+++ b/pkgs/by-name/ze/zerobin/package.nix
@@ -61,7 +61,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Client side encrypted pastebin";
-    homepage = "https://0bin.net/";
+    homepage = "https://github.com/Tygs/0bin";
     license = licenses.wtfpl;
     platforms = platforms.all;
     maintainers = with maintainers; [ julm ];
