From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gperf: enable strictDeps
Date: Wed, 21 Oct 2026 21:48:22 +0000
Message-ID: <577040.patch.2cd36bb99983@nixpkgs.nixlore.dev>
In-Reply-To: <577040@nixpkgs.nixlore.dev>
References: <577040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577040/commits/2cd36bb99983e674c7c178b2d5c99d1c0be719c0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gperf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gp/gperf/package.nix b/pkgs/by-name/gp/gperf/package.nix
index debd4c1caf14..b13c81a5c5d2 100644
--- a/pkgs/by-name/gp/gperf/package.nix
+++ b/pkgs/by-name/gp/gperf/package.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/Yfgq6fkOuBUg3r9bNTbA6PyaT3rNhkIXm7Z2NlgStg=";
   };
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   meta = {
