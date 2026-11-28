From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] munin: 2.0.78 -> 2.0.79
Date: Sat, 28 Nov 2026 02:16:00 +0000
Message-ID: <594428.patch.edea898204fe@nixpkgs.nixlore.dev>
In-Reply-To: <594428@nixpkgs.nixlore.dev>
References: <594428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594428/commits/edea898204fe7f7e1f2a6c86fdf4794fabd74c84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/munin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/munin/package.nix b/pkgs/by-name/mu/munin/package.nix
index fa807a998d3b..588ce337c30f 100644
--- a/pkgs/by-name/mu/munin/package.nix
+++ b/pkgs/by-name/mu/munin/package.nix
@@ -16,14 +16,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.0.78";
+  version = "2.0.79";
   pname = "munin";
 
   src = fetchFromGitHub {
     owner = "munin-monitoring";
     repo = "munin";
     rev = finalAttrs.version;
-    sha256 = "sha256-Ydp5A0mBkyNBIqVpRUt15e0TINXw9xChkPWzQ0AcfqA=";
+    sha256 = "sha256-44092VWR2NLqmStC7sPd9OhMLuhmr2w+oeICnhZXQRc=";
   };
 
   nativeBuildInputs = [
