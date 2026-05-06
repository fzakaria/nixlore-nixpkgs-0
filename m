From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: fix build
Date: Wed, 06 May 2026 21:47:31 +0000
Message-ID: <517452.patch.129b9a5e2d1f@nixpkgs.nixlore.dev>
In-Reply-To: <517452@nixpkgs.nixlore.dev>
References: <517452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517452/commits/129b9a5e2d1f27a4644f6746c840f4c5d88b8647
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13b28bc4ee2646a28b50abbd65c766448413dbf3)
---
 pkgs/by-name/ca/calibre-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 6f4df045268d..4dfb23f303e6 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -132,6 +132,7 @@ python3Packages.buildPythonApplication rec {
     "lxml"
     "pypdf"
     "regex"
+    "requests"
     "tornado"
     "unidecode"
     "wand"
