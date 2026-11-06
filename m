From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncompress: enable strictDeps
Date: Fri, 06 Nov 2026 16:26:59 +0000
Message-ID: <584080.patch.4a8c4d260c9f@nixpkgs.nixlore.dev>
In-Reply-To: <584080@nixpkgs.nixlore.dev>
References: <584080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584080/commits/4a8c4d260c9f8afa3657ffa4531ebe4a5f9f7f2a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncompress/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nc/ncompress/package.nix b/pkgs/by-name/nc/ncompress/package.nix
index 3004eccac908..4e60bbee8921 100644
--- a/pkgs/by-name/nc/ncompress/package.nix
+++ b/pkgs/by-name/nc/ncompress/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+
   makeFlags = [ "PREFIX=$(out)" ];
   installTargets = "install_core";
 
