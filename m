From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 26.7.30 -> 26.9.27
Date: Fri, 02 Oct 2026 19:51:12 +0000
Message-ID: <569559.patch.d8d1e9b7bb0f@nixpkgs.nixlore.dev>
In-Reply-To: <569559@nixpkgs.nixlore.dev>
References: <569559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569559/commits/d8d1e9b7bb0f0c565ba7f7f259a404558600e662
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotcut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index bf20d32bfa21..d84a8f4eb9d2 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shotcut";
-  version = "26.7.30";
+  version = "26.9.27";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZfJ4ADJBCriC67YpRiKbJKW799iJnXcS1dp7AQoz2Ew=";
+    hash = "sha256-Cf0ZcrJGSQgQ6l08qTPeO9p25mz6S+73Piw/LWwNPK4=";
   };
 
   nativeBuildInputs = [
