From: "Matthew Coder" <matthewcoder@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viber: fix libxshmfence library
Date: Sun, 02 Aug 2026 15:00:35 +0000
Message-ID: <548440.patch.2f5e8ceb1ee6@nixpkgs.nixlore.dev>
In-Reply-To: <548440@nixpkgs.nixlore.dev>
References: <548440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548440/commits/2f5e8ceb1ee6ccb1363b4a676a399c04dd97f6f8
X-GitHub-Login: MatthewCoder13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing library
---
 pkgs/by-name/vi/viber/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index 82902371245c..bbbc3af62d72 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -62,6 +62,7 @@
   libxcb-image,
   libxtst,
   libxscrnsaver,
+  libxshmfence,
   libxrender,
   libxrandr,
   libxi,
@@ -163,6 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxrender
     libxscrnsaver
+    libxshmfence
     libxtst
     libxcb
     libxcb-image
