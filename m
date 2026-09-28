From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obitools3: mark as obsolete, superseded by obitools4
Date: Mon, 28 Sep 2026 18:05:12 +0000
Message-ID: <567969.patch.7248c04334fb@nixpkgs.nixlore.dev>
In-Reply-To: <567969@nixpkgs.nixlore.dev>
References: <567969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567969/commits/7248c04334fbfa20dc2254acf4f0760ca319cc1f
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obitools3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ob/obitools3/package.nix b/pkgs/by-name/ob/obitools3/package.nix
index d24a163ee606..309cfaec9bd0 100644
--- a/pkgs/by-name/ob/obitools3/package.nix
+++ b/pkgs/by-name/ob/obitools3/package.nix
@@ -43,5 +43,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.cecill20;
     maintainers = [ lib.maintainers.bzizou ];
     platforms = lib.platforms.all;
+    problems.broken.message = "obitools3 is obsolete and its upstream source (https://git.metabarcoding.org) is no longer available; it is superseded by obitools4.";
   };
 })
