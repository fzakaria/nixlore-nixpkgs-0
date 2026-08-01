From: "Matthew Coder" <matthewcoder@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viber: fix libxshmfence library
Date: Sat, 01 Aug 2026 16:02:22 +0000
Message-ID: <548119.patch.6a3b7f5914e1@nixpkgs.nixlore.dev>
In-Reply-To: <548119@nixpkgs.nixlore.dev>
References: <548119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548119/commits/6a3b7f5914e1c53e84d935d2857d3b2455002ac8
X-GitHub-Login: MatthewCoder13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
