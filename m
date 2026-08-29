From: "hnk" <hnkNkm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mojo: update Bazel vendor hash
Date: Sat, 29 Aug 2026 04:09:49 +0000
Message-ID: <557600.patch.8c46b2992916@nixpkgs.nixlore.dev>
In-Reply-To: <557600@nixpkgs.nixlore.dev>
References: <557600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557600/commits/8c46b29929167c1f60317778ede05d44d94919e5
X-GitHub-Login: hnkNkm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Grok 4.6
---
 pkgs/by-name/mo/mojo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mojo/package.nix b/pkgs/by-name/mo/mojo/package.nix
index 6ad0f80a488a..1d1ace67a59f 100644
--- a/pkgs/by-name/mo/mojo/package.nix
+++ b/pkgs/by-name/mo/mojo/package.nix
@@ -349,7 +349,7 @@ let
     '';
 
     fetchAttrs = {
-      sha256 = "sha256-AcGaD42vWFdMn4b7+NtYzyzaPHRdLnO+pJerwOm9xeo=";
+      sha256 = "sha256-TMNPis92MOPq1HvTlEZCgb3dgDaKT1bkJAgZ+1U/r5g=";
       # Top-level doInstallCheck would otherwise run against the deps tarball.
       doInstallCheck = false;
       # buildBazelPackage forces allowedRequisites on the FOD; discard leftover
