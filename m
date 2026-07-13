From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngircd: 27 -> 28
Date: Mon, 13 Jul 2026 00:44:43 +0000
Message-ID: <541261.patch.24d5709f4442@nixpkgs.nixlore.dev>
In-Reply-To: <541261@nixpkgs.nixlore.dev>
References: <541261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541261/commits/24d5709f444287206580ac33b35ed07b73adeb9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngircd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngircd/package.nix b/pkgs/by-name/ng/ngircd/package.nix
index 7faf81495dc9..198d4f344d8e 100644
--- a/pkgs/by-name/ng/ngircd/package.nix
+++ b/pkgs/by-name/ng/ngircd/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngircd";
-  version = "27";
+  version = "28";
 
   src = fetchurl {
     url = "https://ngircd.barton.de/pub/ngircd/ngircd-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-aJeIAxndXi5zwckBlhNQn4jrW42qWCGjb7yj14XCR7g=";
+    sha256 = "sha256-tIujIKkx1EWuM1xH+IqUBqIPXHHGI77l93VdBSLUNe4=";
   };
 
   configureFlags = [
