From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] soxr: enable structuredAttrs
Date: Thu, 26 Nov 2026 17:31:20 +0000
Message-ID: <593734.patch.279176a497a4@nixpkgs.nixlore.dev>
In-Reply-To: <593734@nixpkgs.nixlore.dev>
References: <593734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593734/commits/279176a497a48a59f442e70ba288de78a3f61804
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soxr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/soxr/package.nix b/pkgs/by-name/so/soxr/package.nix
index af2f6e9fc32f..275b5efc5815 100644
--- a/pkgs/by-name/so/soxr/package.nix
+++ b/pkgs/by-name/so/soxr/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
         'cmake_minimum_required (VERSION 3.10 FATAL_ERROR)'
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Audio resampling library";
     homepage = "https://soxr.sourceforge.net";
