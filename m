From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corepack: enable `structuredAttrs` and `strictDeps`
Date: Sun, 06 Sep 2026 14:27:16 +0000
Message-ID: <560565.patch.8899e2009104@nixpkgs.nixlore.dev>
In-Reply-To: <560565@nixpkgs.nixlore.dev>
References: <560565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560565/commits/8899e200910413101ee808b201cd44a5fd06b74a
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corepack/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
index f083a5848dc5..543672e79260 100644
--- a/pkgs/by-name/co/corepack/package.nix
+++ b/pkgs/by-name/co/corepack/package.nix
@@ -17,6 +17,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "corepack";
   version = "0.36.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "corepack";
