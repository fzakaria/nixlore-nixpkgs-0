From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bvibratr: 1.0.0 -> 1.2.0
Date: Thu, 12 Mar 2026 21:58:29 +0000
Message-ID: <499383.patch.f22efaf42046@nixpkgs.nixlore.dev>
In-Reply-To: <499383@nixpkgs.nixlore.dev>
References: <499383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499383/commits/f22efaf420464d3ba60d81a21d1b69b91d5010f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bv/bvibratr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bv/bvibratr/package.nix b/pkgs/by-name/bv/bvibratr/package.nix
index 03f52f51fcd1..07a3aeccec10 100644
--- a/pkgs/by-name/bv/bvibratr/package.nix
+++ b/pkgs/by-name/bv/bvibratr/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bvibratr";
-  version = "1.0.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "sjaehn";
     repo = "BVibratr";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    sha256 = "sha256-bm4RKyLPR5WL52wXJ8w4YUZ1t9WoqYAw5ApMASVmiAQ=";
+    sha256 = "sha256-V3cy+JlpBjCYr4eyrr9fTuaA7bmi8A2SP5KA4o1qQDU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
