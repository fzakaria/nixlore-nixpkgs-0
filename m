From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-lfs: enable structuredAttrs
Date: Wed, 04 Nov 2026 09:15:40 +0000
Message-ID: <583115.patch.572686af1dbe@nixpkgs.nixlore.dev>
In-Reply-To: <583115@nixpkgs.nixlore.dev>
References: <583115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583115/commits/572686af1dbe5bb3e9bd11710d61b85d5d855973
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-lfs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
index 77084339c959..a74c1d025689 100644
--- a/pkgs/by-name/gi/git-lfs/package.nix
+++ b/pkgs/by-name/gi/git-lfs/package.nix
@@ -14,6 +14,8 @@ buildGoModule (finalAttrs: {
   pname = "git-lfs";
   version = "3.8.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "git-lfs";
     repo = "git-lfs";
