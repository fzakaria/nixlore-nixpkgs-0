From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/39] mono_repo: remove redundant strictDeps / structuredAttrs
Date: Sun, 13 Sep 2026 16:10:58 +0000
Message-ID: <562933.patch.a773b17f8a4e@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/a773b17f8a4e44fda8b9588b642beedcfa0f62b2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mono_repo/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/mo/mono_repo/package.nix b/pkgs/by-name/mo/mono_repo/package.nix
index 1a59bdb618d9..d0cbfc2d1701 100644
--- a/pkgs/by-name/mo/mono_repo/package.nix
+++ b/pkgs/by-name/mo/mono_repo/package.nix
@@ -9,9 +9,6 @@ buildDartApplication (finalAttrs: {
   pname = "mono_repo";
   version = "6.6.3";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   # Fetch the whole monorepo
   src = fetchFromGitHub {
     owner = "google";
