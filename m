From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretalx: relax defusedcsv constraint
Date: Thu, 04 Sep 2025 09:40:19 +0000
Message-ID: <440102.patch.8b56fe735e2c@nixpkgs.nixlore.dev>
In-Reply-To: <440102@nixpkgs.nixlore.dev>
References: <440102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440102/commits/8b56fe735e2c6137ab342af79a266fe2a151ebc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 0f799ed29581..027b0bd60961 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -105,6 +105,7 @@ python.pkgs.buildPythonApplication rec {
     "celery"
     "css_inline"
     "cssutils"
+    "defusedcsv"
     "defusedxml"
     "django-compressor"
     "django-csp"
