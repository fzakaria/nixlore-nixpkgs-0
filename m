From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sequoia-git: Add myself to maintainers
Date: Mon, 30 Mar 2026 18:43:49 +0000
Message-ID: <505071.patch.29f5dd49915e@nixpkgs.nixlore.dev>
In-Reply-To: <505071@nixpkgs.nixlore.dev>
References: <505071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505071/commits/29f5dd49915eef07f6a6a814359ba8f473d2c39f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/se/sequoia-git/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
index 252e82f07553..47ef3dcee3a9 100644
--- a/pkgs/by-name/se/sequoia-git/package.nix
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -55,6 +55,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     homepage = "https://sequoia-pgp.gitlab.io/sequoia-git";
     license = lib.licenses.lgpl2Plus;
+    maintainers = [ lib.maintainers.matthiasbeyer ];
     mainProgram = "sq-git";
   };
 }
