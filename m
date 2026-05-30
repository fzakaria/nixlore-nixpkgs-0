From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nginx-config-formatter: use tag/hash in fetcher
Date: Sat, 30 May 2026 09:24:23 +0000
Message-ID: <525888.patch.22159ce6946c@nixpkgs.nixlore.dev>
In-Reply-To: <525888@nixpkgs.nixlore.dev>
References: <525888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525888/commits/22159ce6946cc8d8ac5f6fad31bfcae14fb6b6ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/nginx-config-formatter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/nginx-config-formatter/package.nix b/pkgs/by-name/ng/nginx-config-formatter/package.nix
index 254fec050b4d..c62ea6d1ffec 100644
--- a/pkgs/by-name/ng/nginx-config-formatter/package.nix
+++ b/pkgs/by-name/ng/nginx-config-formatter/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "slomkowski";
     repo = "nginx-config-formatter";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-HB1knL/q1G2z6RyVCsOyIKpp4O6x68/93ccvox1FKGQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HB1knL/q1G2z6RyVCsOyIKpp4O6x68/93ccvox1FKGQ=";
   };
 
   buildInputs = [ python3 ];
