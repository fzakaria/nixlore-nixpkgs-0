From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsamplerate: enable structuredAttrs
Date: Thu, 26 Nov 2026 10:53:08 +0000
Message-ID: <593556.patch.5afc53d87d5f@nixpkgs.nixlore.dev>
In-Reply-To: <593556@nixpkgs.nixlore.dev>
References: <593556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593556/commits/5afc53d87d5f2f3b9544b941f8fb297c464ac8ac
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsamplerate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsamplerate/package.nix b/pkgs/by-name/li/libsamplerate/package.nix
index c4c2bcfe0232..0e2d81483335 100644
--- a/pkgs/by-name/li/libsamplerate/package.nix
+++ b/pkgs/by-name/li/libsamplerate/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Sample Rate Converter for audio";
     homepage = "https://libsndfile.github.io/libsamplerate/";
