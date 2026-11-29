From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direnv: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:07:12 +0000
Message-ID: <595274.patch.132b55059641@nixpkgs.nixlore.dev>
In-Reply-To: <595274@nixpkgs.nixlore.dev>
References: <595274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595274/commits/132b550596410f97e7eea80f7917d05cab40a6ed
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direnv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 549f7a3f818e..c77fe0673a04 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -13,6 +13,8 @@ buildGoModule (finalAttrs: {
   pname = "direnv";
   version = "2.38.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "direnv";
     repo = "direnv";
