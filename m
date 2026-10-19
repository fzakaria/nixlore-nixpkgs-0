From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrpp: 1.3.0-unstable-2026-03-24 -> 1.3.0-unstable-2026-07-05
Date: Mon, 19 Oct 2026 09:02:09 +0000
Message-ID: <575890.patch.b89390f9e746@nixpkgs.nixlore.dev>
In-Reply-To: <575890@nixpkgs.nixlore.dev>
References: <575890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575890/commits/b89390f9e746e7e3a1687a5c17e405b09b51bbb9
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
index e6789ff39352..2678412aeb1c 100644
--- a/pkgs/by-name/sd/sdrpp/package.nix
+++ b/pkgs/by-name/sd/sdrpp/package.nix
@@ -84,13 +84,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "sdrpp";
 
   upstreamVersion = "1.3.0";
-  version = "${finalAttrs.upstreamVersion}-unstable-2026-03-24";
+  version = "${finalAttrs.upstreamVersion}-unstable-2026-07-05";
 
   src = fetchFromGitHub {
     owner = "AlexandreRouma";
     repo = "SDRPlusPlus";
-    rev = "a6df4d58e5f6b3045883a70aeb8fb41fd5dbf1d9";
-    hash = "sha256-VzeLGQTnRur5vB+M5TovpLhI2QYKvpZjZjthuGyjcm0=";
+    rev = "8c9f5ee8fe405775bfcd62c8c8f8c0fc928a64af";
+    hash = "sha256-P5wFOqdjRQTzUyI7pPaO1cYj3QZSeu5YZsl2qKou4Is=";
   };
 
   patches = [
