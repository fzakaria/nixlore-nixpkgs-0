From: "Ivan Berlin" <me@godmod.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-meet-prosody: 1.0.8737 -> 1.0.9268
Date: Mon, 03 Aug 2026 02:56:31 +0000
Message-ID: <548651.patch.1a5eed0a53e3@nixpkgs.nixlore.dev>
In-Reply-To: <548651@nixpkgs.nixlore.dev>
References: <548651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548651/commits/1a5eed0a53e3ac11193b90c4bb6328c259d7e028
X-GitHub-Login: g0dm0d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-meet-prosody/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-meet-prosody/package.nix b/pkgs/by-name/ji/jitsi-meet-prosody/package.nix
index fe37ca46d0a7..dd6660abe8ca 100644
--- a/pkgs/by-name/ji/jitsi-meet-prosody/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-prosody/package.nix
@@ -8,10 +8,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jitsi-meet-prosody";
-  version = "1.0.8737";
+  version = "1.0.9268";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jitsi-meet-prosody_${finalAttrs.version}-1_all.deb";
-    sha256 = "fZs1ng1mtxwXgJAQqxAlrNrqUQJc9fGlxJKwuTJLENc=";
+    sha256 = "ItA3mlQC+MZrwuBQtXE6wXNi79JpvKdwqXKLVBbX2rw=";
   };
 
   nativeBuildInputs = [ dpkg ];
