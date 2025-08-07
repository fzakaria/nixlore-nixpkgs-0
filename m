From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/ko/komari-agent/package.nix
Date: Thu, 07 Aug 2025 13:06:14 +0000
Message-ID: <431743.patch.95edad5007e0@nixpkgs.nixlore.dev>
In-Reply-To: <431743@nixpkgs.nixlore.dev>
References: <431743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431743/commits/95edad5007e06c1c2309754b3c03ddf05e81428e
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ko/komari-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/komari-agent/package.nix b/pkgs/by-name/ko/komari-agent/package.nix
index efbd7f58f3e0..79907f4c3ec7 100644
--- a/pkgs/by-name/ko/komari-agent/package.nix
+++ b/pkgs/by-name/ko/komari-agent/package.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "komari-monitor";
     repo = "komari-agent";
-    rev = version;
+    tag = version;
     hash = "sha256-Zh1YYDMZXw2KILhMemGWO/BcOxNaeJ1gCoDCkRQ/kAw=";
   };
 
