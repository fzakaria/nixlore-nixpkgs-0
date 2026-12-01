From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] srtp: enable strictDeps
Date: Tue, 01 Dec 2026 11:51:58 +0000
Message-ID: <596073.patch.6a6ebc38b868@nixpkgs.nixlore.dev>
In-Reply-To: <596073@nixpkgs.nixlore.dev>
References: <596073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596073/commits/6a6ebc38b868978ec64d3d72a21ffb648243a97c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srtp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sr/srtp/package.nix b/pkgs/by-name/sr/srtp/package.nix
index e917d7b948ca..94d1961ca2ac 100644
--- a/pkgs/by-name/sr/srtp/package.nix
+++ b/pkgs/by-name/sr/srtp/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  strictDeps = true;
+
   # rtpw tests hang
   preConfigure = ''
     rm test/rtpw_test.sh \
