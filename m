From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 26.7.30 -> 26.9.6
Date: Thu, 17 Sep 2026 01:43:19 +0000
Message-ID: <564072.patch.f1b1cb70e21d@nixpkgs.nixlore.dev>
In-Reply-To: <564072@nixpkgs.nixlore.dev>
References: <564072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564072/commits/f1b1cb70e21d433d92b76535101ef6b9d526b31a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotcut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index bf20d32bfa21..c4fd480b4a04 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shotcut";
-  version = "26.7.30";
+  version = "26.9.6";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZfJ4ADJBCriC67YpRiKbJKW799iJnXcS1dp7AQoz2Ew=";
+    hash = "sha256-sUSTA2rxfocG1CGNJa27uCb7cakdqKsqxgvrPFMAH24=";
   };
 
   nativeBuildInputs = [
