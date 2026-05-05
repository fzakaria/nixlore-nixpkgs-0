From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adns: 1.6.1 -> 1.7.0
Date: Tue, 05 May 2026 22:34:57 +0000
Message-ID: <517046.patch.932f347b80c4@nixpkgs.nixlore.dev>
In-Reply-To: <517046@nixpkgs.nixlore.dev>
References: <517046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517046/commits/932f347b80c426046ba6b584ba92bc4166762282
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adns/package.nix b/pkgs/by-name/ad/adns/package.nix
index 70c04d94aadd..cce50a33b045 100644
--- a/pkgs/by-name/ad/adns/package.nix
+++ b/pkgs/by-name/ad/adns/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adns";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchurl {
     urls = [
       "https://www.chiark.greenend.org.uk/~ian/adns/ftp/adns-${finalAttrs.version}.tar.gz"
       "mirror://gnu/adns/adns-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-cTizeJt1Br1oP0UdT32FMHepGAO3s12G7GZ/D5zUAc0=";
+    hash = "sha256-L/q8SFO7HHDinmWF6hXf74sr24a2zKrQo7jJK11SbRs=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin.patch ];
