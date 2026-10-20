From: "blinry" <mail@blinry.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tic-80: disown
Date: Tue, 20 Oct 2026 13:13:40 +0000
Message-ID: <576393.patch.44bdc23c43a8@nixpkgs.nixlore.dev>
In-Reply-To: <576393@nixpkgs.nixlore.dev>
References: <576393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576393/commits/44bdc23c43a85326f4028323bab47229b0e71b63
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks my heart to let this project go, but TIC-80 is being
maintained using LLMs since last month. I disagree with that way of
leading a community.

It has had two new releases since then. I will not spend my free time
packaging slop.
---
 pkgs/by-name/ti/tic-80/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
index 0a90d7f497f5..c4dc99de6938 100644
--- a/pkgs/by-name/ti/tic-80/package.nix
+++ b/pkgs/by-name/ti/tic-80/package.nix
@@ -118,6 +118,6 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "tic80";
-    maintainers = with lib.maintainers; [ blinry ];
+    maintainers = [ ];
   };
 }
