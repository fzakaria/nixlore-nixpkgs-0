From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] salut: fix version number
Date: Sat, 07 Nov 2026 19:46:48 +0000
Message-ID: <584661.patch.4f64186de8e9@nixpkgs.nixlore.dev>
In-Reply-To: <584661@nixpkgs.nixlore.dev>
References: <584661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584661/commits/4f64186de8e98897dbeb139dc838ba95418b0362
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/sa/salut/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/salut/package.nix b/pkgs/by-name/sa/salut/package.nix
index 46eb31d0a87a..ce564942f340 100644
--- a/pkgs/by-name/sa/salut/package.nix
+++ b/pkgs/by-name/sa/salut/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "salut";
-  version = "3.0.1-unstable-2022-12-17";
+  version = "0.3.1-unstable-2022-12-17";
 
   src = fetchFromGitLab {
     owner = "snakedye";
