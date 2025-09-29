From: "Jennings Zhang" <dev@sl.jennin.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimblast: fix getopt dependency
Date: Mon, 29 Sep 2025 03:51:07 +0000
Message-ID: <447066.patch.0c45175bbb0e@nixpkgs.nixlore.dev>
In-Reply-To: <447066@nixpkgs.nixlore.dev>
References: <447066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447066/commits/0c45175bbb0e9bc3cbabd6c1ff5f80e3f8c03c32
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimblast/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
index 7cfe020022fd..8b67de42d3d2 100644
--- a/pkgs/by-name/gr/grimblast/package.nix
+++ b/pkgs/by-name/gr/grimblast/package.nix
@@ -12,6 +12,7 @@
   libnotify,
   slurp,
   wl-clipboard,
+  unixtools,
   bash,
   nix-update-script,
 }:
@@ -54,6 +55,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           libnotify
           slurp
           wl-clipboard
+          unixtools.getopt
         ]
       }"
   '';
