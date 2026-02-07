From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nix-prefetch-fossil: add path to JSON output
Date: Sat, 07 Feb 2026 18:40:30 +0000
Message-ID: <488059.patch.c97c45cda640@nixpkgs.nixlore.dev>
In-Reply-To: <488059@nixpkgs.nixlore.dev>
References: <488059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488059/commits/c97c45cda640124a27442a128520588cf9de7138
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfossil/nix-prefetch-fossil | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchfossil/nix-prefetch-fossil b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
index b1bf33789914..0e1ce4d9c060 100755
--- a/pkgs/build-support/fetchfossil/nix-prefetch-fossil
+++ b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
@@ -124,6 +124,7 @@ cat <<EOF
   "url": "$url",
   "rev": "$actualRev",
   "date": "$actualDatetime",
+  "path": "$finalPath",
   "$hashType": "$hash",
   "hash": "$(nix-hash --to-sri --type $hashType $hash)"
 }
