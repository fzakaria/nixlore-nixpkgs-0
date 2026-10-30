From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkl: 0.32.1 -> 0.32.2
Date: Fri, 30 Oct 2026 09:44:27 +0000
Message-ID: <580898.patch.5d8aab8081aa@nixpkgs.nixlore.dev>
In-Reply-To: <580898@nixpkgs.nixlore.dev>
References: <580898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580898/commits/5d8aab8081aa16d011881d2108c0fb9f43c8b53b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index d0535a48c8e9..66385ae97bcb 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkl";
-  version = "0.32.1";
+  version = "0.32.2";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "pkl";
     tag = finalAttrs.version;
-    hash = "sha256-jO18ugPyHv7NsaZyJYHFusoYRqR6SJm2JgPvVZkF/Nw=";
+    hash = "sha256-7z2vFfFaZD2APcijl9AWepD4YmJ/YKyDJ6T0KTbPbAk=";
     leaveDotGit = true;
     postFetch = ''
       pushd $out
