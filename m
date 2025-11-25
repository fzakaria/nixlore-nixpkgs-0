From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aseq2json: fix sourceRoot
Date: Tue, 25 Nov 2025 10:52:38 +0000
Message-ID: <464888.patch.394c692f6513@nixpkgs.nixlore.dev>
In-Reply-To: <464888@nixpkgs.nixlore.dev>
References: <464888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464888/commits/394c692f65131fb587d48578e10ff195869bfafa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aseq2json/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/aseq2json/package.nix b/pkgs/by-name/as/aseq2json/package.nix
index d975ca8164ba..b15ca24b85e4 100644
--- a/pkgs/by-name/as/aseq2json/package.nix
+++ b/pkgs/by-name/as/aseq2json/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "8572e6313a0d7ec95492dcab04a46c5dd30ef33a";
     hash = "sha256-LQ9LLVumi3GN6c9tuMSOd1Bs2pgrwrLLQbs5XF+NZeA=";
   };
-  sourceRoot = "source/aseq2json";
+  sourceRoot = "${finalAttrs.src.name}/aseq2json";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
