From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cpio: enable strictDeps
Date: Thu, 01 Oct 2026 11:08:01 +0000
Message-ID: <568983.patch.78a6ad66ec69@nixpkgs.nixlore.dev>
In-Reply-To: <568983@nixpkgs.nixlore.dev>
References: <568983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568983/commits/78a6ad66ec69cf0ac8135f46e7afb4110dd0db0f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cp/cpio/package.nix b/pkgs/by-name/cp/cpio/package.nix
index e8d8c6221980..1a36998b05e7 100644
--- a/pkgs/by-name/cp/cpio/package.nix
+++ b/pkgs/by-name/cp/cpio/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     texinfo # for makeinfo
   ];
 
+  strictDeps = true;
+
   separateDebugInfo = true;
 
   # The code won't compile in c23 mode.
