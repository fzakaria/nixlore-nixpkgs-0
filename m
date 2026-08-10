From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] hello: enable strictDeps
Date: Mon, 10 Aug 2026 12:11:19 +0000
Message-ID: <551108.patch.a12b10477b54@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/a12b10477b54bcdb8ec0d817e0d092f59f08aca4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 3a9966200bf7..33f1d6aeae4a 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   doInstallCheck = true;
