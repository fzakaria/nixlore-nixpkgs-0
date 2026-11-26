From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf: 3.12.1 -> 3.12.2
Date: Thu, 26 Nov 2026 13:52:37 +0000
Message-ID: <593645.patch.ff9043335ebc@nixpkgs.nixlore.dev>
In-Reply-To: <593645@nixpkgs.nixlore.dev>
References: <593645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593645/commits/ff9043335ebceb6a93983841448e14459ae9f090
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
index 744b8b8f29e8..41dd29de9968 100644
--- a/pkgs/by-name/we/werf/package.nix
+++ b/pkgs/by-name/we/werf/package.nix
@@ -10,18 +10,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "werf";
-  version = "3.12.1";
+  version = "3.12.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "werf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QAsb2mLCJR2GWXp3/J8DrIaKHlFx6D+fiW5Nf8ksmJc=";
+    hash = "sha256-rcBfXiLF4TY3x07beLEzaujw8HFSs4L/3JaXTXZac+s=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-XNBoFr7dF41tL0JqRv/MB6cO8z6HZ53NMoXcKs5eqjg=";
+  vendorHash = "sha256-YiH2bvMg1IF4xWj7WZKVO0md2oLsS+EuZmqZ9GJDWUs=";
 
   strictDeps = true;
   nativeBuildInputs = [ installShellFiles ];
