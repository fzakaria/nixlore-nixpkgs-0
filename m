From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsamplerate: enable strictDeps
Date: Thu, 26 Nov 2026 10:53:07 +0000
Message-ID: <593556.patch.4cbc517fcb0b@nixpkgs.nixlore.dev>
In-Reply-To: <593556@nixpkgs.nixlore.dev>
References: <593556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593556/commits/4cbc517fcb0b13ae60927ecc2b01a639f4ec3810
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsamplerate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsamplerate/package.nix b/pkgs/by-name/li/libsamplerate/package.nix
index 7064c788bcf2..c4c2bcfe0232 100644
--- a/pkgs/by-name/li/libsamplerate/package.nix
+++ b/pkgs/by-name/li/libsamplerate/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libsndfile ];
 
+  strictDeps = true;
+
   configureFlags = [ "--disable-fftw" ];
 
   outputs = [
