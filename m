From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-micro-benchmarks: 7.5.2 -> 7.5.3
Date: Fri, 06 Nov 2026 12:43:34 +0000
Message-ID: <584000.patch.826a6f1b3bb7@nixpkgs.nixlore.dev>
In-Reply-To: <584000@nixpkgs.nixlore.dev>
References: <584000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584000/commits/826a6f1b3bb7376cf6cfa8691087c29e4992dd56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-micro-benchmarks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osu-micro-benchmarks/package.nix b/pkgs/by-name/os/osu-micro-benchmarks/package.nix
index 6ba29571ae30..839c85baba29 100644
--- a/pkgs/by-name/os/osu-micro-benchmarks/package.nix
+++ b/pkgs/by-name/os/osu-micro-benchmarks/package.nix
@@ -11,11 +11,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osu-micro-benchmarks";
-  version = "7.5.2";
+  version = "7.5.3";
 
   src = fetchurl {
     url = "https://mvapich.cse.ohio-state.edu/download/mvapich/osu-micro-benchmarks-${finalAttrs.version}.tar.gz";
-    hash = "sha256-YY3j0LESL3OpIpF30toeXNYuQxGQWAy5FfJgWEnLu9w=";
+    hash = "sha256-q3+XBlnhTJJG8+rEOChXP1Geq/NP/5c05vgxqGLK6ms=";
   };
 
   nativeBuildInputs = [ mpi ];
