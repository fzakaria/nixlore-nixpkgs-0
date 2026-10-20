From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runoff: 3.1.0-unstable-2026-05-01 -> 1.0.0
Date: Tue, 20 Oct 2026 16:19:09 +0000
Message-ID: <576468.patch.13ca67980c87@nixpkgs.nixlore.dev>
In-Reply-To: <576468@nixpkgs.nixlore.dev>
References: <576468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576468/commits/13ca67980c873bd3cc13da43e8bae3dd0a15fa96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runoff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/runoff/package.nix b/pkgs/by-name/ru/runoff/package.nix
index 0efd1740398a..bf8d699e1ede 100644
--- a/pkgs/by-name/ru/runoff/package.nix
+++ b/pkgs/by-name/ru/runoff/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "runoff";
-  version = "3.1.0-unstable-2026-05-01";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
