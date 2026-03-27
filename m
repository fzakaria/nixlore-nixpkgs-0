From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: Re-enable AVIF support
Date: Fri, 27 Mar 2026 14:01:04 +0000
Message-ID: <504112.patch.a416d248be9a@nixpkgs.nixlore.dev>
In-Reply-To: <504112@nixpkgs.nixlore.dev>
References: <504112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504112/commits/a416d248be9a00b777fa17ca60e2711555943d05
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The referenced issues all appear to be closed. A simple compile and export test showed no issues.
---
 pkgs/by-name/da/darktable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index e554dbef3f06..29264498f56e 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation rec {
     lensfun
     lerc
     libaom
-    #libavif # TODO re-enable once cmake files are fixed (#425306)
+    libavif
     libdatrie
     libepoxy
     libexif
