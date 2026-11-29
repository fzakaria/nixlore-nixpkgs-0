From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xenia-canary: add iedame to maintainers
Date: Sun, 29 Nov 2026 11:47:45 +0000
Message-ID: <594998.patch.7f1233b5b86f@nixpkgs.nixlore.dev>
In-Reply-To: <594998@nixpkgs.nixlore.dev>
References: <594998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594998/commits/7f1233b5b86f13e2cc87fbe2fb595beb2a3301e3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xe/xenia-canary/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index b8f3d050c0d6..90b5d4b8a537 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -114,7 +114,10 @@ llvmPackages_20.stdenv.mkDerivation {
     description = "Xbox 360 Emulator Research Project";
     homepage = "https://github.com/xenia-canary/xenia-canary";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ tuxy ];
+    maintainers = with lib.maintainers; [
+      iedame
+      tuxy
+    ];
     mainProgram = "xenia_canary";
     platforms = [ "x86_64-linux" ];
   };
