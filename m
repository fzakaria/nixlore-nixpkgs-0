From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjpg-streamer: unstable-2019-05-24 -> 1.0.0
Date: Tue, 25 Aug 2026 19:56:18 +0000
Message-ID: <556513.patch.374c228bb331@nixpkgs.nixlore.dev>
In-Reply-To: <556513@nixpkgs.nixlore.dev>
References: <556513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556513/commits/374c228bb3316466394c3ba397ca2c7c06fcf09b
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjpg-streamer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mj/mjpg-streamer/package.nix b/pkgs/by-name/mj/mjpg-streamer/package.nix
index 4eee1013c963..f264149e0bb1 100644
--- a/pkgs/by-name/mj/mjpg-streamer/package.nix
+++ b/pkgs/by-name/mj/mjpg-streamer/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "mjpg-streamer";
-  version = "unstable-2019-05-24";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "jacksonliam";
