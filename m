From: "Cass" <44643640+cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: add libxcb-util to FHS dependencies
Date: Thu, 11 Jun 2026 15:58:27 +0000
Message-ID: <530774.patch.7600c6efbd45@nixpkgs.nixlore.dev>
In-Reply-To: <530774@nixpkgs.nixlore.dev>
References: <530774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530774/commits/7600c6efbd45a14872c77e91d7acc5b8d8cf780f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #524832

(cherry picked from commit b6b31116d8f6054f9771c9bc2f00d679ff2aade1)
---
 pkgs/by-name/zo/zoom-us/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 916792aec826..75bdf2ed11c3 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -197,8 +197,9 @@ let
       pkgs.libxrandr
       pkgs.libxrender
       pkgs.libxtst
-      pkgs.libxcb
       pkgs.libxshmfence
+      pkgs.libxcb
+      pkgs.libxcb-util
       pkgs.libxcb-cursor
       pkgs.libxcb-image
       pkgs.libxcb-keysyms
