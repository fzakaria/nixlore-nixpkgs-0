From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prow: enable structuredAttrs
Date: Sat, 28 Nov 2026 22:15:52 +0000
Message-ID: <594746.patch.3d5245073be8@nixpkgs.nixlore.dev>
In-Reply-To: <594746@nixpkgs.nixlore.dev>
References: <594746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594746/commits/3d5245073be8c46446664f2391037d33568dec13
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prow/package.nix b/pkgs/by-name/pr/prow/package.nix
index 560b0949c634..da603d9e5bfd 100644
--- a/pkgs/by-name/pr/prow/package.nix
+++ b/pkgs/by-name/pr/prow/package.nix
@@ -11,6 +11,8 @@ buildGoModule rec {
   version = "0-unstable-2026-08-08";
   rev = "d06078952878afaf40df8696be3199ecc85e4837";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     inherit rev;
 
