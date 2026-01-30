From: "daskladas" <xvzrsm@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixhist: fix formatting
Date: Fri, 30 Jan 2026 08:53:48 +0000
Message-ID: <485259.patch.cbaf40d41211@nixpkgs.nixlore.dev>
In-Reply-To: <485259@nixpkgs.nixlore.dev>
References: <485259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485259/commits/cbaf40d41211b9587992f0fb9849836be9c62bfa
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixhist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixhist/package.nix b/pkgs/by-name/ni/nixhist/package.nix
index 6c78ad610f77..9666594c9235 100644
--- a/pkgs/by-name/ni/nixhist/package.nix
+++ b/pkgs/by-name/ni/nixhist/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
     description = "A TUI for viewing, comparing, and managing NixOS generations";
     homepage = "https://github.com/daskladas/nixhist";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
     mainProgram = "nixhist";
     platforms = lib.platforms.linux;
   };
