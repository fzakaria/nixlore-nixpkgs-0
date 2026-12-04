From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libao: use tag / convert to sri hash
Date: Fri, 04 Dec 2026 15:03:30 +0000
Message-ID: <597532.patch.d6487a2e87d4@nixpkgs.nixlore.dev>
In-Reply-To: <597532@nixpkgs.nixlore.dev>
References: <597532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597532/commits/d6487a2e87d4af440d0124266452030204952284
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libao/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libao/package.nix b/pkgs/by-name/li/libao/package.nix
index 258a5220743b..e45a69686a33 100644
--- a/pkgs/by-name/li/libao/package.nix
+++ b/pkgs/by-name/li/libao/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "xiph";
     repo = "libao";
-    rev = finalAttrs.version;
-    sha256 = "0svgk4sc9kdhcsfyvbvgm5vpbg3sfr6z5rliflrw49v3x2i4vxq5";
+    tag = finalAttrs.version;
+    hash = "sha256-BfdNouhjJ8IzdZHm8k12erx1d6lvr+2dZrDNxDSZb2s=";
   };
 
   patches = [
