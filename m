From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] principia: 2026.09.19 -> 2026.10.22
Date: Thu, 22 Oct 2026 16:56:51 +0000
Message-ID: <577452.patch.a58ab364c55e@nixpkgs.nixlore.dev>
In-Reply-To: <577452@nixpkgs.nixlore.dev>
References: <577452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577452/commits/a58ab364c55ef401b0ac93875d2a82ada7218ab4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/principia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/principia/package.nix b/pkgs/by-name/pr/principia/package.nix
index cef9aef8be15..6eb474d618a7 100644
--- a/pkgs/by-name/pr/principia/package.nix
+++ b/pkgs/by-name/pr/principia/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "principia";
-  version = "2026.09.19";
+  version = "2026.10.22";
 
   src = fetchFromGitHub {
     owner = "Bithack";
     repo = "principia";
     tag = finalAttrs.version;
-    hash = "sha256-376lezpSdl1m19W5NnyPWiYDvqCG8OovBxmfGJJmC+k=";
+    hash = "sha256-ccx8jyHoxOa7GZQHsmV3JfazHsRpCcbz/vU9S4RHn3A=";
   };
 
   nativeBuildInputs = [
