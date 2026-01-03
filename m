From: "Changseo Jang" <beleap@beleap.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-notifier: set mainProgram
Date: Sat, 03 Jan 2026 20:06:39 +0000
Message-ID: <476686.patch.f60921b62e2d@nixpkgs.nixlore.dev>
In-Reply-To: <476686@nixpkgs.nixlore.dev>
References: <476686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476686/commits/f60921b62e2d2bd3448f09e9b65e4a7aa62b8f71
X-GitHub-Login: BeLeap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-notifier/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index 1f4e97ec2715..9cca1d289092 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/julienXX/terminal-notifier";
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
+    mainProgram = "terminal-notifier";
   };
 }
