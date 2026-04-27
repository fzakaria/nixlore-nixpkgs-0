From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello: enable __structuredAttrs
Date: Mon, 27 Apr 2026 00:56:58 +0000
Message-ID: <513834.patch.1d3923eb606d@nixpkgs.nixlore.dev>
In-Reply-To: <513834@nixpkgs.nixlore.dev>
References: <513834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513834/commits/1d3923eb606d15cfcdfe605c08b02e3a796e06e1
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's useful to have an example package that builds with structured
attrs for testing purposes.

Related-to: #509697

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/he/hello/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 605a4dcf4717..e0b688917e46 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hello";
   version = "2.12.3";
 
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://gnu/hello/hello-${finalAttrs.version}.tar.gz";
     hash = "sha256-DV9gFUOC/uELEUocNOeF2LH0kgc64tOm97FHaHs2aqA=";
