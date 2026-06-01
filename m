From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hybridreverb2: drop pcre
Date: Mon, 01 Jun 2026 22:03:02 +0000
Message-ID: <526900.patch.e4b27fb86c88@nixpkgs.nixlore.dev>
In-Reply-To: <526900@nixpkgs.nixlore.dev>
References: <526900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526900/commits/e4b27fb86c88e756c746b7d55443ffb245321f81
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hybridreverb2/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/hy/hybridreverb2/package.nix b/pkgs/by-name/hy/hybridreverb2/package.nix
index af49089fd471..aff59ffb2b21 100644
--- a/pkgs/by-name/hy/hybridreverb2/package.nix
+++ b/pkgs/by-name/hy/hybridreverb2/package.nix
@@ -10,7 +10,6 @@
   freetype,
   libx11,
   gtk3,
-  pcre,
   libpthread-stubs,
   libxdmcp,
   libxkbcommon,
@@ -58,7 +57,6 @@ stdenv.mkDerivation rec {
     freetype
     libx11
     gtk3
-    pcre
     libpthread-stubs
     libxdmcp
     libxkbcommon
