From: "haansn08" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] poezio: 0.16 -> 0.18
Date: Wed, 27 May 2026 15:22:18 +0000
Message-ID: <524894.patch.3ed300907a6b@nixpkgs.nixlore.dev>
In-Reply-To: <524894@nixpkgs.nixlore.dev>
References: <524894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524894/commits/3ed300907a6b5ccd3d963cea89d98c4fd4317025
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poezio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
index 78a64d62ee49..834cd4ea8701 100644
--- a/pkgs/by-name/po/poezio/package.nix
+++ b/pkgs/by-name/po/poezio/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "poezio";
-  version = "0.16";
+  version = "0.18";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "poezio";
     repo = "poezio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bpudgf9oZ+7w7izAuWYKFVO9CIHraHaGvRKLDuSIF7c=";
+    hash = "sha256-/QGxJrWK8Sl+t8SBsU8ZAMU/5pR+daf7Q43jczzENmw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
