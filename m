From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libuchardet: enable strictDeps
Date: Mon, 30 Nov 2026 15:10:26 +0000
Message-ID: <595610.patch.8f7d81323837@nixpkgs.nixlore.dev>
In-Reply-To: <595610@nixpkgs.nixlore.dev>
References: <595610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595610/commits/8f7d81323837c14ee037253a6e110bc3c2cca40d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuchardet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libuchardet/package.nix b/pkgs/by-name/li/libuchardet/package.nix
index 58acbb661009..ab0062725809 100644
--- a/pkgs/by-name/li/libuchardet/package.nix
+++ b/pkgs/by-name/li/libuchardet/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  strictDeps = true;
+
   doCheck = !stdenv.hostPlatform.isi686; # tests fail on i686
 
   meta = {
