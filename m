From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-smf: 1.4.5 -> 1.4.6
Date: Sat, 03 Oct 2026 10:19:10 +0000
Message-ID: <569743.patch.ba6ba63eb9b8@nixpkgs.nixlore.dev>
In-Reply-To: <569743@nixpkgs.nixlore.dev>
References: <569743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569743/commits/ba6ba63eb9b88042a4ab1805116942d02061532d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-smf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-smf/package.nix b/pkgs/by-name/fr/free5gc-smf/package.nix
index e747fa3cc49b..d70553fb98d0 100644
--- a/pkgs/by-name/fr/free5gc-smf/package.nix
+++ b/pkgs/by-name/fr/free5gc-smf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-smf";
-  version = "1.4.5";
+  version = "1.4.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "smf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-izw+XoSqdP+MpSrzjSZ36FY0bkifaSbWGqXWVB/R7+o=";
+    hash = "sha256-DvOvaUzbELXpDkrROOBd7JbkrkZ35mJjvrOj8SA4zIg=";
   };
 
-  vendorHash = "sha256-bJT3ymL1BV9eEK8q2BmCyGeKB4E0iuJ/ocTSfWmO0mA=";
+  vendorHash = "sha256-17v1MvnyqxEs+xZr1wQRX7iBevlrhCUvcuYRPujYVXk=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
