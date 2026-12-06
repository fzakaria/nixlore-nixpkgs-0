From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf: 3.12.2 -> 3.14.0
Date: Sun, 06 Dec 2026 17:24:48 +0000
Message-ID: <598378.patch.a571edc534f1@nixpkgs.nixlore.dev>
In-Reply-To: <598378@nixpkgs.nixlore.dev>
References: <598378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598378/commits/a571edc534f110bf144988e9637f2b1fb7ec8c5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
index 41dd29de9968..18337a6f1adf 100644
--- a/pkgs/by-name/we/werf/package.nix
+++ b/pkgs/by-name/we/werf/package.nix
@@ -10,18 +10,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "werf";
-  version = "3.12.2";
+  version = "3.14.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "werf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rcBfXiLF4TY3x07beLEzaujw8HFSs4L/3JaXTXZac+s=";
+    hash = "sha256-wWBaLg7HcGSB7mSGf4JdrIb17MNh2RYkoFHY3iG4dF4=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-YiH2bvMg1IF4xWj7WZKVO0md2oLsS+EuZmqZ9GJDWUs=";
+  vendorHash = "sha256-Krw4efReYCZAF4nOtogtkcyaVr5IRLDSjLRnSpmK43I=";
 
   strictDeps = true;
   nativeBuildInputs = [ installShellFiles ];
