From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zsh: enable structuredAttrs
Date: Sat, 05 Dec 2026 20:03:44 +0000
Message-ID: <598084.patch.5bd2dc7a60a5@nixpkgs.nixlore.dev>
In-Reply-To: <598084@nixpkgs.nixlore.dev>
References: <598084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598084/commits/5bd2dc7a60a517480a9525c3da03205fc3fa16ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index 5230b94e23b5..9409d2276f47 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -130,6 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
     HOST_PATH=$out/bin:$HOST_PATH patchShebangs --host $out/share/zsh/*/functions
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Z shell";
     longDescription = ''
