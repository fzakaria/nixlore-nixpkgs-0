From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] temurin-bin: enable strictDeps
Date: Thu, 26 Nov 2026 21:34:57 +0000
Message-ID: <593859.patch.3d2db475e952@nixpkgs.nixlore.dev>
In-Reply-To: <593859@nixpkgs.nixlore.dev>
References: <593859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593859/commits/3d2db475e9520c9cdb54f50fd5a94584193c2fa7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/temurin-bin/jdk-linux-base.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 429a46b5e372..1f713ce9297a 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -97,6 +97,8 @@ let
         makeWrapper
       ];
 
+      strictDeps = true;
+
       # See: https://github.com/NixOS/patchelf/issues/10
       dontStrip = 1;
 
