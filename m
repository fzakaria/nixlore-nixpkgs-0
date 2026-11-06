From: "lillecarl" <carl.andersson@dynamist.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python316FreeThreading: build from python316
Date: Fri, 06 Nov 2026 12:10:29 +0000
Message-ID: <583990.patch.219aa1bc6838@nixpkgs.nixlore.dev>
In-Reply-To: <583990@nixpkgs.nixlore.dev>
References: <583990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583990/commits/219aa1bc683872e9d285c96521b2230de37db069
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python316FreeThreading overrides python315, so it is Python 3.15.0
with the same derivation as python315FreeThreading. Override python316,
as the attribute name says. The python316 init (#573949) added it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da470c83fb26..07d5a4c82f45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4340,7 +4340,7 @@ with pkgs;
     pythonAttr = "python315FreeThreading";
     enableGIL = false;
   };
-  python316FreeThreading = python315.override {
+  python316FreeThreading = python316.override {
     self = python316FreeThreading;
     pythonAttr = "python316FreeThreading";
     enableGIL = false;
