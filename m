From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsndfile: enable structuredAttrs
Date: Sat, 17 Oct 2026 19:44:39 +0000
Message-ID: <575374.patch.bca9acaeaca2@nixpkgs.nixlore.dev>
In-Reply-To: <575374@nixpkgs.nixlore.dev>
References: <575374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575374/commits/bca9acaeaca22e38390ef1d3dfbf5244ad3a682b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsndfile/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsndfile/package.nix b/pkgs/by-name/li/libsndfile/package.nix
index a3c4947367a7..5f989afd8cbc 100644
--- a/pkgs/by-name/li/libsndfile/package.nix
+++ b/pkgs/by-name/li/libsndfile/package.nix
@@ -111,6 +111,8 @@ stdenv.mkDerivation (finalAttrs: {
     lame = (lame.override { sndfileFileIOSupport = true; });
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C library for reading and writing files containing sampled sound";
     homepage = "https://libsndfile.github.io/libsndfile/";
