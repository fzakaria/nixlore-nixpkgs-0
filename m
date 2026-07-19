From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpart: 1.7.0 -> 1.7.1
Date: Sun, 19 Jul 2026 13:44:19 +0000
Message-ID: <543515.patch.2efeb439e287@nixpkgs.nixlore.dev>
In-Reply-To: <543515@nixpkgs.nixlore.dev>
References: <543515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543515/commits/2efeb439e287f9a402d6693d6a1534a651ae6387
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fpart/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fp/fpart/package.nix b/pkgs/by-name/fp/fpart/package.nix
index 1858a238e017..1284944439f8 100644
--- a/pkgs/by-name/fp/fpart/package.nix
+++ b/pkgs/by-name/fp/fpart/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fpart";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "martymac";
     repo = "fpart";
     rev = "fpart-${finalAttrs.version}";
-    sha256 = "sha256-BQGSKDSuK2iB0o2v8I+XOwhYtU/0QtMevt4pgIfRhNQ=";
+    sha256 = "sha256-S+paRGjqALohSkm3kpbsiYiYZyC4WWL3ccTMX0FGhEg=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
