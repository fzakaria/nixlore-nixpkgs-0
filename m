From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] pre-commit: add booxter as maintainer
Date: Sat, 29 Aug 2026 17:02:01 +0000
Message-ID: <557750.patch.a61dc66ea8a8@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/a61dc66ea8a843fb9fbdedd72fb296761fe62449
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 446a16ebb7bd..93de0eb0dfea 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -216,6 +216,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/pre-commit/pre-commit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      booxter
       borisbabic
       savtrip
     ];
