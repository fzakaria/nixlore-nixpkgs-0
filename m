From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidfuzz-cpp: 3.3.5 -> 3.4.0
Date: Thu, 10 Dec 2026 03:16:36 +0000
Message-ID: <600136.patch.c1dd061e32f6@nixpkgs.nixlore.dev>
In-Reply-To: <600136@nixpkgs.nixlore.dev>
References: <600136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600136/commits/c1dd061e32f68c1f2f2cfe68522d98162b6e65b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidfuzz-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
index 6f65948fb562..2d05ee25d20f 100644
--- a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
+++ b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapidfuzz-cpp";
-  version = "3.3.5";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "rapidfuzz-cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Q6VwRqPErsYyiApc6qhqWIKOAq9tkQcqmP8LEq2QKqo=";
+    hash = "sha256-7VM3rPkPdKQsTZfu5y3M+5sp3MWcLMpz3YrZfPTByzY=";
   };
 
   nativeBuildInputs = [
