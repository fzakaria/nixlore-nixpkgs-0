From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] cygwin.w32api: remove trailing slashes from {inc,lib}dir
Date: Tue, 30 Sep 2025 16:24:00 +0000
Message-ID: <447520.patch.5766af5c1950@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/5766af5c1950e52f910f9e35743d2242502b1696
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/w32api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
index bee269007663..b99f84e67365 100644
--- a/pkgs/os-specific/cygwin/w32api/default.nix
+++ b/pkgs/os-specific/cygwin/w32api/default.nix
@@ -27,8 +27,8 @@
     enableParallelBuilding = true;
 
     passthru = {
-      incdir = "/include/w32api/";
-      libdir = "/lib/w32api/";
+      incdir = "/include/w32api";
+      libdir = "/lib/w32api";
     };
 
     meta = {
