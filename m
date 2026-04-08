From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dr14_tmeter: 1.0.16-unstable-2025-09-27 -> 1.0.16
Date: Wed, 08 Apr 2026 17:37:19 +0000
Message-ID: <508014.patch.b723c858665c@nixpkgs.nixlore.dev>
In-Reply-To: <508014@nixpkgs.nixlore.dev>
References: <508014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508014/commits/b723c858665cde9597fa248597f1915b08c5f6f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dr14_tmeter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/dr14_tmeter/package.nix b/pkgs/by-name/dr/dr14_tmeter/package.nix
index 921b920cc613..4a824f2da1eb 100644
--- a/pkgs/by-name/dr/dr14_tmeter/package.nix
+++ b/pkgs/by-name/dr/dr14_tmeter/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "dr14_tmeter";
-  version = "1.0.16-unstable-2025-09-27";
+  version = "1.0.16";
   format = "setuptools";
 
   src = fetchFromGitHub {
