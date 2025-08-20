From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] varnish60: 6.0.14 -> 6.0.15
Date: Wed, 20 Aug 2025 22:09:49 +0000
Message-ID: <435415.patch.cb5634e5c0b7@nixpkgs.nixlore.dev>
In-Reply-To: <435415@nixpkgs.nixlore.dev>
References: <435415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435415/commits/cb5634e5c0b7cd1dac3196ca69bb2a3658b8e645
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-8671
https://varnish-cache.org/security/VSV00017.html

Changes:
https://github.com/varnishcache/varnish-cache/blob/6.0/doc/changes.rst#varnish-cache-6014-2025-05-12
(cherry picked from commit 4076dea28de6a94ba258d2dd0862dca6fdd8c179)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index a3e75ff16aee..c49203664fad 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -90,8 +90,8 @@ in
 {
   # EOL (LTS) TBA
   varnish60 = common {
-    version = "6.0.14";
-    hash = "sha256-tZlBf3ppntxxYSufEJ86ot6ujvnbfIyZOu9B3kDJ72k=";
+    version = "6.0.15";
+    hash = "sha256-VV0G10Glo+svBju+3G8gmRMF3w4nz8oj6X1v/28q5qw=";
   };
   # EOL 2026-03-15
   varnish77 = common {
