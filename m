From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: fix build
Date: Sat, 25 Apr 2026 20:40:07 +0000
Message-ID: <513464.patch.13b28bc4ee26@nixpkgs.nixlore.dev>
In-Reply-To: <513464@nixpkgs.nixlore.dev>
References: <513464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513464/commits/13b28bc4ee2646a28b50abbd65c766448413dbf3
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 0c2cd0fa6729..4f67ba476f80 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -133,6 +133,7 @@ python3Packages.buildPythonApplication rec {
     "lxml"
     "pypdf"
     "regex"
+    "requests"
     "tornado"
     "unidecode"
     "wand"
