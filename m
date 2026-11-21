From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sxbar: enable strict dependency handling
Date: Sat, 21 Nov 2026 06:41:09 +0000
Message-ID: <591188.patch.46bcbfb31a33@nixpkgs.nixlore.dev>
In-Reply-To: <591188@nixpkgs.nixlore.dev>
References: <591188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591188/commits/46bcbfb31a33f768ea943fe8aef19110597af2c8
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sxbar/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sx/sxbar/package.nix b/pkgs/by-name/sx/sxbar/package.nix
index 2a0666400485..c9a4ecdc388d 100644
--- a/pkgs/by-name/sx/sxbar/package.nix
+++ b/pkgs/by-name/sx/sxbar/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation {
   pname = "sxbar";
   version = "1.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "uint23";
     repo = "sxbar";
