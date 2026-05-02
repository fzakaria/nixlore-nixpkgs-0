From: "nescias" <nescias@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-git: enable `__structuredAttrs`
Date: Sat, 02 May 2026 07:35:17 +0000
Message-ID: <515769.patch.8802da6028ea@nixpkgs.nixlore.dev>
In-Reply-To: <515769@nixpkgs.nixlore.dev>
References: <515769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515769/commits/8802da6028eac74e6f95a030e8114ffefbaafdc6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/se/sequoia-git/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
index a2f8d1d8b402..926be6c54991 100644
--- a/pkgs/by-name/se/sequoia-git/package.nix
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -52,6 +52,8 @@ rustPlatform.buildRustPackage (final: {
     installShellCompletion --fish ${final.env.ASSET_OUT_DIR}/shell-completions/${final.meta.mainProgram}.fish
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://sequoia-pgp.gitlab.io/sequoia-git";
     license = lib.licenses.lgpl2Plus;
