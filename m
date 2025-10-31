From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/82] rPackages.rdss: add home
Date: Fri, 31 Oct 2025 23:06:23 +0000
Message-ID: <457385.patch.dd9e58d030d8@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/dd9e58d030d85de937c94c153c6f339bc382e835
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's dependency, dataverse needed it
---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4df2ec6c11d9..dc8178978fb3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1677,6 +1677,7 @@ let
     "dataverse"
     "immuneSIM"
     "mastif"
+    "rdss"
     "shinymeta"
     "shinyobjects"
     "wppi"
