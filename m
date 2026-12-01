From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] srtp: enable structuredAttrs
Date: Tue, 01 Dec 2026 11:51:59 +0000
Message-ID: <596073.patch.0ff4d666cbf6@nixpkgs.nixlore.dev>
In-Reply-To: <596073@nixpkgs.nixlore.dev>
References: <596073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596073/commits/0ff4d666cbf6672db23faa6ae1970d9e260832a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srtp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sr/srtp/package.nix b/pkgs/by-name/sr/srtp/package.nix
index 94d1961ca2ac..c676b70b1e21 100644
--- a/pkgs/by-name/sr/srtp/package.nix
+++ b/pkgs/by-name/sr/srtp/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/cisco/libsrtp";
     description = "Secure RTP (SRTP) Reference Implementation";
