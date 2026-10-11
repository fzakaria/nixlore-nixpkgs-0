From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm-check-updates: 23.1.0 -> 23.1.1
Date: Sun, 11 Oct 2026 02:09:46 +0000
Message-ID: <572660.patch.b3d606f82519@nixpkgs.nixlore.dev>
In-Reply-To: <572660@nixpkgs.nixlore.dev>
References: <572660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572660/commits/b3d606f82519f6f3060db36802c5008eabbb1cd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npm-check-updates/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npm-check-updates/package.nix b/pkgs/by-name/np/npm-check-updates/package.nix
index 2aab5924300e..96bbc3270f3a 100644
--- a/pkgs/by-name/np/npm-check-updates/package.nix
+++ b/pkgs/by-name/np/npm-check-updates/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "npm-check-updates";
-  version = "23.1.0";
+  version = "23.1.1";
 
   src = fetchFromGitHub {
     owner = "raineorshine";
     repo = "npm-check-updates";
     tag = "v${version}";
-    hash = "sha256-YLATcN4n/QOpUk4w6cl9GJkugUrX82LRuvLBbPHTClA=";
+    hash = "sha256-Q1ibfq+wCPScwWD/ttvz4WuBylY0WQMVbTZgCfh7hQg=";
   };
 
-  npmDepsHash = "sha256-Wmipt2xYmlt64Rc8rQOyUU6jZz/B7Zs31YO4c099Tmw=";
+  npmDepsHash = "sha256-qyc66Onx9j1Psg9aUGMZA1mV+TzyfjxgQyYCGjWsdxc=";
 
   postPatch = ''
     sed -i '/"prepare"/d' package.json
