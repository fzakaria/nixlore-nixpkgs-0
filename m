From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: enable structuredAttrs
Date: Wed, 04 Nov 2026 14:39:20 +0000
Message-ID: <583200.patch.19ca0e3e54f5@nixpkgs.nixlore.dev>
In-Reply-To: <583200@nixpkgs.nixlore.dev>
References: <583200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583200/commits/19ca0e3e54f544f640f70acfe5f12c9f72a24413
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsync/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 9f94ca51fcc8..ad289f23558e 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -148,6 +148,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Fast incremental file transfer utility";
     homepage = "https://rsync.samba.org/";
