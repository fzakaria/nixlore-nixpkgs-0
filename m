From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libgpg-error: enable strictDeps
Date: Wed, 12 Aug 2026 18:06:20 +0000
Message-ID: <551973.patch.4f4267d14ff8@nixpkgs.nixlore.dev>
In-Reply-To: <551973@nixpkgs.nixlore.dev>
References: <551973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551973/commits/4f4267d14ff811f749b8848e66bd62c8c0552321
X-GitHub-Login: SFrijters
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
