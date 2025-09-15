From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlspool: fix build
Date: Mon, 15 Sep 2025 10:11:46 +0000
Message-ID: <443114.patch.65124e3086c1@nixpkgs.nixlore.dev>
In-Reply-To: <443114@nixpkgs.nixlore.dev>
References: <443114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443114/commits/65124e3086c1f9371af66d6c5bd6ab258e408911
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlspool/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tl/tlspool/package.nix b/pkgs/by-name/tl/tlspool/package.nix
index b56f864c9ef1..7c5404e804c0 100644
--- a/pkgs/by-name/tl/tlspool/package.nix
+++ b/pkgs/by-name/tl/tlspool/package.nix
@@ -15,6 +15,7 @@
   p11-kit,
   quickder,
   unbound,
+  openssl,
   gitUpdater,
 }:
 
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     p11-kit
     quickder
     unbound
+    openssl
   ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
