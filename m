From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] terminal-notifier: use tag instead of rev
Date: Tue, 09 Jun 2026 03:36:32 +0000
Message-ID: <529756.patch.4078f2344fa4@nixpkgs.nixlore.dev>
In-Reply-To: <529756@nixpkgs.nixlore.dev>
References: <529756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529756/commits/4078f2344fa4956f3522cbdd8ce37458131ad5e9
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-notifier/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index b3e8e75e6d02..16b303379bef 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "julienXX";
     repo = "terminal-notifier";
-    rev = version;
+    tag = version;
     sha256 = "sha256-Hd9cI3R2nQK2deBb5CBYz4DTHAEcO4vzqtA5qZwa1Ao=";
   };
 
