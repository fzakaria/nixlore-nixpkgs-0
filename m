From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvgm: 0-unstable-2026-02-19 -> 0-unstable-2026-03-01
Date: Sat, 28 Mar 2026 05:15:59 +0000
Message-ID: <504289.patch.260abbab7d0d@nixpkgs.nixlore.dev>
In-Reply-To: <504289@nixpkgs.nixlore.dev>
References: <504289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504289/commits/260abbab7d0dd9afacac3e638f6f3814c8135610
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvgm/package.nix b/pkgs/by-name/li/libvgm/package.nix
index e46d6e0adfd4..4c6aa7133832 100644
--- a/pkgs/by-name/li/libvgm/package.nix
+++ b/pkgs/by-name/li/libvgm/package.nix
@@ -38,13 +38,13 @@ assert enableTools -> enableAudio && enableEmulation && enableLibplayer;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvgm";
-  version = "0-unstable-2026-02-19";
+  version = "0-unstable-2026-03-01";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "libvgm";
-    rev = "a16858c4b92e297eaf9ddd602ecb790a5b980b69";
-    hash = "sha256-oFxrWt8Mznr9vrAnGRZKGv0vKetOp5RO1a3bG538Uog=";
+    rev = "9f376fbca88db3e9fd169a8b145b7d6932a020a9";
+    hash = "sha256-pWhq+mmk7DJ5qxt9ncWYZlfNw5tjpPHqn5ctCCMfsUk=";
   };
 
   outputs = [
