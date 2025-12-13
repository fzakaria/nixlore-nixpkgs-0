From: "JollyDevelopment" <jolly.development@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tribler: fix missing ui png
Date: Sat, 13 Dec 2025 01:41:40 +0000
Message-ID: <470319.patch.f883d6e79f7a@nixpkgs.nixlore.dev>
In-Reply-To: <470319@nixpkgs.nixlore.dev>
References: <470319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470319/commits/f883d6e79f7ac1245e57fa48bcdea14cfa12fba3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88aecc4e0c5aff884c95c4c5dc220bf0b25eac25)
---
 pkgs/by-name/tr/tribler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index 17cd26773c38..73dacfd98fb8 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -115,7 +115,7 @@ python3.pkgs.buildPythonApplication {
   '';
 
   postInstall = ''
-    ln -s ${tribler-webui} $out/lib/python*/site-packages/tribler/ui
+    ln -s ${tribler-webui} $out/${python312.sitePackages}/tribler/ui
   '';
 
   preFixup = ''
