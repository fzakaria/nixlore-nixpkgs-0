From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomecast: unstable-2022-04-23 -> OSXv1.4.1
Date: Tue, 26 Aug 2025 03:42:43 +0000
Message-ID: <436997.patch.b016060f2945@nixpkgs.nixlore.dev>
In-Reply-To: <436997@nixpkgs.nixlore.dev>
References: <436997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436997/commits/b016060f29452ed46fda022b3b1eb454a4b72e22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnomecast/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnomecast/package.nix b/pkgs/by-name/gn/gnomecast/package.nix
index 9e3dfc81f715..99d99aefa2bd 100644
--- a/pkgs/by-name/gn/gnomecast/package.nix
+++ b/pkgs/by-name/gn/gnomecast/package.nix
@@ -12,7 +12,7 @@
 with python3Packages;
 buildPythonApplication {
   pname = "gnomecast";
-  version = "unstable-2022-04-23";
+  version = "OSXv1.4.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
