From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: 2025.9.3 -> 2025.9.4
Date: Mon, 16 Feb 2026 12:07:42 +0000
Message-ID: <491012.patch.2511b5233a6f@nixpkgs.nixlore.dev>
In-Reply-To: <491012@nixpkgs.nixlore.dev>
References: <491012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491012/commits/2511b5233a6fb52a9acac50dbc5c2f87dd90b798
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20260216-release-2026-1-1/
https://github.com/pretix/pretix/compare/refs/tags/v2025.9.3...refs/tags/v2025.9.4

Fixes: CVE-2026-2415
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 370ad847eb5f..ade92ce1e33c 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -42,13 +42,13 @@ let
   };
 
   pname = "pretix";
-  version = "2025.9.3";
+  version = "2025.9.4";
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     rev = "refs/tags/v${version}";
-    hash = "sha256-C5O6r7TUta0Ql86eDtDzVVX0uX7UzbL2UMG0XCvENvw=";
+    hash = "sha256-lBdQxHP+jwKE47FG3KJQjACZFTx+Ltoyp3/G26tL8Nk=";
   };
 
   npmDeps = buildNpmPackage {
