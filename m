From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] soapyplutosdr: set strictDeps & __structuredAttrs
Date: Sat, 31 Oct 2026 12:31:40 +0000
Message-ID: <581390.patch.17ff96bf031a@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/17ff96bf031a660a8b0f9eaee2d70160245a0aa9
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyplutosdr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/soapyplutosdr/package.nix b/pkgs/by-name/so/soapyplutosdr/package.nix
index 9ccfaf7a85c6..39a164b2e6cd 100644
--- a/pkgs/by-name/so/soapyplutosdr/package.nix
+++ b/pkgs/by-name/so/soapyplutosdr/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
