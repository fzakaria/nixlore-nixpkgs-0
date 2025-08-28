From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradience: 0.4.1 -> 0.4.1-patch1
Date: Thu, 28 Aug 2025 22:18:19 +0000
Message-ID: <438058.patch.160deba6956f@nixpkgs.nixlore.dev>
In-Reply-To: <438058@nixpkgs.nixlore.dev>
References: <438058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438058/commits/160deba6956f7a55c02f9eb89ca779e6700ad707
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradience/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gradience/package.nix b/pkgs/by-name/gr/gradience/package.nix
index d1718efec750..2b0a78e14fb3 100644
--- a/pkgs/by-name/gr/gradience/package.nix
+++ b/pkgs/by-name/gr/gradience/package.nix
@@ -23,7 +23,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "gradience";
-  version = "0.4.1";
+  version = "0.4.1-patch1";
 
   src = fetchFromGitHub {
     owner = "GradienceTeam";
