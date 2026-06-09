From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] terminal-notifier: update meta
Date: Tue, 09 Jun 2026 03:36:33 +0000
Message-ID: <529756.patch.c192e48eb8df@nixpkgs.nixlore.dev>
In-Reply-To: <529756@nixpkgs.nixlore.dev>
References: <529756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529756/commits/c192e48eb8df0d65af7cc4667dcc0e020e0097b0
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-notifier/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index 16b303379bef..29f1448c0dcf 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -9,7 +9,6 @@
 
 stdenv.mkDerivation rec {
   pname = "terminal-notifier";
-
   version = "2.0.0";
 
   src = fetchFromGitHub {
@@ -39,6 +38,7 @@ stdenv.mkDerivation rec {
   meta = {
     maintainers = [ ];
     homepage = "https://github.com/julienXX/terminal-notifier";
+    description = "Send User Notifications on macOS from the command-line";
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     mainProgram = "terminal-notifier";
