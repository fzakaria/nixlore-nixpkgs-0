From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] libgpg-error: enable strictDeps
Date: Mon, 24 Aug 2026 09:35:09 +0000
Message-ID: <556004.patch.9b4652364fdd@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/9b4652364fddbc09a0cff24c3421508c28a8edb8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgpg-error/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
index 1c6d8590da60..a0ceefab9a48 100644
--- a/pkgs/by-name/li/libgpg-error/package.nix
+++ b/pkgs/by-name/li/libgpg-error/package.nix
@@ -81,6 +81,8 @@ stdenv.mkDerivation (
       gettext
     ];
 
+    strictDeps = true;
+
     postConfigure =
       # For some reason, /bin/sh on OpenIndiana leads to this at the end of the
       # `config.status' run:
