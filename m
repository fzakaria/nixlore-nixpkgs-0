From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calendar-cli: 1.0.2 -> 1.0.1
Date: Tue, 10 Mar 2026 04:37:51 +0000
Message-ID: <498449.patch.354a13813626@nixpkgs.nixlore.dev>
In-Reply-To: <498449@nixpkgs.nixlore.dev>
References: <498449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498449/commits/354a1381362690516cb00270c6ab5e4c2129f069
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calendar-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
index 78399f5cfd44..350ef4eb43db 100644
--- a/pkgs/by-name/ca/calendar-cli/package.nix
+++ b/pkgs/by-name/ca/calendar-cli/package.nix
@@ -12,7 +12,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "calendar-cli";
-  version = "1.0.2";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
