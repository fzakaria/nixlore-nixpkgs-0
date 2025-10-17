From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zerobin: set meta.changelog
Date: Fri, 17 Oct 2025 18:20:24 +0000
Message-ID: <453004.patch.e335f7b3da30@nixpkgs.nixlore.dev>
In-Reply-To: <453004@nixpkgs.nixlore.dev>
References: <453004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453004/commits/e335f7b3da307047fc2d26c725c7352246e5411a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9a47a4d1dd7fd33b40f1cb3e9e634b5448a8595)
---
 pkgs/by-name/ze/zerobin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zerobin/package.nix b/pkgs/by-name/ze/zerobin/package.nix
index 69e0b9d5c7cd..78129a498170 100644
--- a/pkgs/by-name/ze/zerobin/package.nix
+++ b/pkgs/by-name/ze/zerobin/package.nix
@@ -62,6 +62,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Client side encrypted pastebin";
     homepage = "https://github.com/Tygs/0bin";
+    changelog = "https://github.com/Tygs/0bin/releases/tag/v${version}";
     license = licenses.wtfpl;
     platforms = platforms.all;
     maintainers = with maintainers; [ julm ];
