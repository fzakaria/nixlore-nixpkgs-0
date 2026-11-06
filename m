From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] giflib: enable strictDeps
Date: Fri, 06 Nov 2026 17:34:50 +0000
Message-ID: <584103.patch.535d44ba6fde@nixpkgs.nixlore.dev>
In-Reply-To: <584103@nixpkgs.nixlore.dev>
References: <584103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584103/commits/535d44ba6fde8c6845a57ecaa30d27ed08cd8643
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giflib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/giflib/package.nix b/pkgs/by-name/gi/giflib/package.nix
index c984148686fb..5695182dd1fa 100644
--- a/pkgs/by-name/gi/giflib/package.nix
+++ b/pkgs/by-name/gi/giflib/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     fixDarwinDylibNames
   ];
 
+  strictDeps = true;
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ]
