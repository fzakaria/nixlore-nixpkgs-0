From: "Clara Rostock" <clara@complexvector.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] svt-av1-hdr: refactor
Date: Thu, 18 Jun 2026 23:25:01 +0000
Message-ID: <533141.patch.f7130d185e7a@nixpkgs.nixlore.dev>
In-Reply-To: <533141@nixpkgs.nixlore.dev>
References: <533141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533141/commits/f7130d185e7a500d987c2212c8d5129036e2d623
X-GitHub-Login: claraphyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-hdr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-hdr/package.nix b/pkgs/by-name/sv/svt-av1-hdr/package.nix
index 52542ea93341..0357e71cd080 100644
--- a/pkgs/by-name/sv/svt-av1-hdr/package.nix
+++ b/pkgs/by-name/sv/svt-av1-hdr/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-n66RPDTfBsPCR/4y8dpU3Au1WZHpkpln899e2+LKxto=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   cmakeBuildType = "Release";
 
   cmakeFlags =
@@ -77,7 +80,4 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "SvtAv1EncApp";
   };
-
-  strictDeps = true;
-  __structuredAttrs = true;
 })
