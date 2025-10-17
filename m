From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zerobin: set meta.changelog
Date: Fri, 17 Oct 2025 06:33:50 +0000
Message-ID: <452837.patch.f9a47a4d1dd7@nixpkgs.nixlore.dev>
In-Reply-To: <452837@nixpkgs.nixlore.dev>
References: <452837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452837/commits/f9a47a4d1dd7fd33b40f1cb3e9e634b5448a8595
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zerobin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zerobin/package.nix b/pkgs/by-name/ze/zerobin/package.nix
index c54975f967f0..c267b38d883b 100644
--- a/pkgs/by-name/ze/zerobin/package.nix
+++ b/pkgs/by-name/ze/zerobin/package.nix
@@ -63,6 +63,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Client side encrypted pastebin";
     homepage = "https://github.com/Tygs/0bin";
+    changelog = "https://github.com/Tygs/0bin/releases/tag/v${version}";
     license = licenses.wtfpl;
     platforms = platforms.all;
     maintainers = with maintainers; [ julm ];
