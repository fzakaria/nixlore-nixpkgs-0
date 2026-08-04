From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vectorcode: relax chroma-hnswlib
Date: Tue, 04 Aug 2026 11:05:15 +0000
Message-ID: <549102.patch.7745ae838134@nixpkgs.nixlore.dev>
In-Reply-To: <549102@nixpkgs.nixlore.dev>
References: <549102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549102/commits/7745ae83813406589133d5038603505dd3b5810b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 29f6325183ff..fe3da8ac47be 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -30,6 +30,7 @@ let
           inherit version src;
           hash = "sha256-lHRBXJa/OFNf4x7afEJw9XcuDveTBIy3XpQ3+19JXn4=";
         };
+        pythonRelaxDeps = [ "chroma-hnswlib" ];
         postPatch = null;
         build-system = with self; [
           setuptools
