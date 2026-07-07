From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaglyrics: 1.2.2-unstable-2021-06-17 -> 1.2.2
Date: Tue, 07 Jul 2026 03:00:04 +0000
Message-ID: <539131.patch.642e0f3f0381@nixpkgs.nixlore.dev>
In-Reply-To: <539131@nixpkgs.nixlore.dev>
References: <539131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539131/commits/642e0f3f038158782721e02671f45acdae3ac42c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaglyrics/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swaglyrics/package.nix b/pkgs/by-name/sw/swaglyrics/package.nix
index 9f4d2026f85e..70c060cf9ad9 100644
--- a/pkgs/by-name/sw/swaglyrics/package.nix
+++ b/pkgs/by-name/sw/swaglyrics/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "swaglyrics";
-  version = "1.2.2-unstable-2021-06-17";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
