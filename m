From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.glib2: 4.3.3 -> 4.3.6
Date: Mon, 25 May 2026 18:57:32 +0000
Message-ID: <524148.patch.548109cb5c2a@nixpkgs.nixlore.dev>
In-Reply-To: <524148@nixpkgs.nixlore.dev>
References: <524148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524148/commits/548109cb5c2a4519999446a9668021b694fb76d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.7
(cherry picked from commit 4a4c0f5b9e296f1265a3655c0dc7b6fd2a2b8e3e)
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 315651612d95..07939c16f864 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -1662,10 +1662,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dd66xccm6zg2szhcn740nvk3bhzknw169knr992qlf43hvsz2qa";
+      sha256 = "1k71h37jv0hn61sw9nrmph6mlw1y2d4bibk43163ndj7v1vfq76j";
       type = "gem";
     };
-    version = "4.3.3";
+    version = "4.3.6";
   };
   globalid = {
     dependencies = [ "activesupport" ];
