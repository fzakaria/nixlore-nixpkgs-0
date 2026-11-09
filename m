From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] payme: 1.2.4 -> 1.3.1
Date: Mon, 09 Nov 2026 13:34:29 +0000
Message-ID: <585464.patch.d007c3320985@nixpkgs.nixlore.dev>
In-Reply-To: <585464@nixpkgs.nixlore.dev>
References: <585464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585464/commits/d007c33209855e337b0a2841d95ef738f085a8b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/payme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
index eb07c2c569c9..85aad7d9b2a7 100644
--- a/pkgs/by-name/pa/payme/package.nix
+++ b/pkgs/by-name/pa/payme/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "payme";
-  version = "1.2.4";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "payme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GXJjjCruDjL5+ag3aUJAHPLOvbwux9FBnyqXJ52WifE=";
+    hash = "sha256-w4/77Q0w+eYG5f2MnJsR1REwdUpNApiYVKl9/gaktDc=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
