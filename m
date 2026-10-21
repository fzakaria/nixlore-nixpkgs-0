From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gperf: enable structuredAttrs
Date: Wed, 21 Oct 2026 21:48:23 +0000
Message-ID: <577040.patch.a6571168c38b@nixpkgs.nixlore.dev>
In-Reply-To: <577040@nixpkgs.nixlore.dev>
References: <577040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577040/commits/a6571168c38b836b911a54e06e7ce92d5288903c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gperf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gp/gperf/package.nix b/pkgs/by-name/gp/gperf/package.nix
index b13c81a5c5d2..8b3318a0d0b6 100644
--- a/pkgs/by-name/gp/gperf/package.nix
+++ b/pkgs/by-name/gp/gperf/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Perfect hash function generator";
 
