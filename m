From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk2: mark as being removed in 26.11
Date: Thu, 23 Jul 2026 22:14:39 +0000
Message-ID: <545055.patch.7cb9f881c427@nixpkgs.nixlore.dev>
In-Reply-To: <545055@nixpkgs.nixlore.dev>
References: <545055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545055/commits/7cb9f881c4273b4f952c971eec0356b368ea0e97
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 3f05469c1afc..4cf36a17accc 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -175,5 +175,9 @@ stdenv.mkDerivation (finalAttrs: {
       "gdk-x11-2.0"
       "gtk+-x11-2.0"
     ];
+    problems.removal = {
+      message = "gtk2 is deprecated and will be removed from Nixpkgs 26.11 because its final release 2.24.33 happened in December 2020.";
+      urls = [ "https://github.com/NixOS/nixpkgs/issues/410814" ];
+    };
   };
 })
