From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-stella: 0-unstable-2026-04-02 -> 0-unstable-2026-06-01
Date: Wed, 06 May 2026 10:57:58 +0000
Message-ID: <517269.patch.2aae144ec159@nixpkgs.nixlore.dev>
In-Reply-To: <517269@nixpkgs.nixlore.dev>
References: <517269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517269/commits/2aae144ec159b43a09282764c1761c0eb660b5dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-stella/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-stella/package.nix b/pkgs/by-name/hi/highscore-stella/package.nix
index 2b924bb6b63a..7a11fe7c7ef2 100644
--- a/pkgs/by-name/hi/highscore-stella/package.nix
+++ b/pkgs/by-name/hi/highscore-stella/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-stella";
-  version = "0-unstable-2026-04-02";
+  version = "0-unstable-2026-06-01";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "stella";
-    rev = "d4e5a1f26fd62766e2ff9eb070f59efa89d68ed6";
-    hash = "sha256-/TbINGmvsDFxTwdaewg1Hv/fDQMk4ELz6j1TDLaffUQ=";
+    rev = "f1572c44150d1e772e4d1f4e6ff4284ac8609905";
+    hash = "sha256-ly5jkz6LewoZXon2z77EdPnnGqnp4cbTQQuJsRffuxg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/os/highscore";
