From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typescript-go: enable __structuredAttrs
Date: Fri, 04 Sep 2026 21:00:43 +0000
Message-ID: <560009.patch.83ca8af6aabe@nixpkgs.nixlore.dev>
In-Reply-To: <560009@nixpkgs.nixlore.dev>
References: <560009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560009/commits/83ca8af6aabec6db9edc2704b6ed3260e107556f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9bdf768824312bc10da6587b37e4e81cf3fb65a5)
---
 pkgs/by-name/ty/typescript-go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 47b55c9086d0..5cb3d1e9aa25 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -18,6 +18,8 @@ buildGoModule (finalAttrs: {
   pname = "typescript-go";
   version = "7.0.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript";
