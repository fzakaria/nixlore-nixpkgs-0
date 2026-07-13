From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxmark3: 4.21128 -> 4.23346
Date: Mon, 13 Jul 2026 17:29:47 +0000
Message-ID: <541541.patch.2cc00253cb62@nixpkgs.nixlore.dev>
In-Reply-To: <541541@nixpkgs.nixlore.dev>
References: <541541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541541/commits/2cc00253cb626086155c5eb0c5c0615a6b24bef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxmark3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxmark3/package.nix b/pkgs/by-name/pr/proxmark3/package.nix
index 868e5796ddeb..b5dc7d338c39 100644
--- a/pkgs/by-name/pr/proxmark3/package.nix
+++ b/pkgs/by-name/pr/proxmark3/package.nix
@@ -30,13 +30,13 @@
 assert withBlueshark -> stdenv.hostPlatform.isLinux;
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxmark3";
-  version = "4.21128";
+  version = "4.23346";
 
   src = fetchFromGitHub {
     owner = "RfidResearchGroup";
     repo = "proxmark3";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KlSYbYEdLVsQCbRilqolGewH5ra9QXOHVgYk34aCous=";
+    hash = "sha256-/YQHqy/GBHoa0yLQsPlUIPlAI+CNNuXaMYFmnYYDURU=";
   };
 
   postPatch = ''
