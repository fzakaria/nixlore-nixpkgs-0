From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chafa: enable strictDeps
Date: Mon, 17 Aug 2026 13:25:06 +0000
Message-ID: <553658.patch.8c81274bcf4b@nixpkgs.nixlore.dev>
In-Reply-To: <553658@nixpkgs.nixlore.dev>
References: <553658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553658/commits/8c81274bcf4b047ee13cf5c41f3c40c4a4e49133
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chafa/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index 43e222e2016f..f77e5e66f7fb 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.18.2";
   pname = "chafa";
 
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "hpjansson";
     repo = "chafa";
