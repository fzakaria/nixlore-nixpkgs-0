From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1: fix hash mismatch in patch
Date: Sat, 27 Sep 2025 11:16:32 +0000
Message-ID: <446618.patch.49bb7d7ec2e5@nixpkgs.nixlore.dev>
In-Reply-To: <446618@nixpkgs.nixlore.dev>
References: <446618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446618/commits/49bb7d7ec2e5867b9f75dab74629ec21cd94a8b1
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 53eed9de216e..16e38b382c2c 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (fetchpatch2 {
       url = "https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch?full_index=1";
-      hash = "sha256-QVdvqWWT5tlNKBX9pQJwWgaOq+wNkYiBJTSeytRxrwo=";
+      hash = "sha256-Y3DpWXfdEsXSzz9yhtvKUpvkwAsY1lYIP8daEgho5Gs=";
     })
   ];
 
