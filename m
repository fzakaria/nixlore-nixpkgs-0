From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] celt: use https for sources
Date: Wed, 04 Mar 2026 13:14:20 +0000
Message-ID: <496560.patch.97af7a051b08@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/97af7a051b08bd96ee41ba85f8b8ce61266cf893
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/development/libraries/celt/0.5.1.nix   | 2 +-
 pkgs/development/libraries/celt/0.7.nix     | 2 +-
 pkgs/development/libraries/celt/default.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/celt/0.5.1.nix b/pkgs/development/libraries/celt/0.5.1.nix
index ce69981e82e6..b812f1e7067b 100644
--- a/pkgs/development/libraries/celt/0.5.1.nix
+++ b/pkgs/development/libraries/celt/0.5.1.nix
@@ -6,7 +6,7 @@ callPackage ./generic.nix (
     version = "0.5.1.3";
 
     src = fetchurl {
-      url = "http://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
+      url = "https://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
       sha256 = "0bkam9z5vnrxpbxkkh9kw6yzjka9di56h11iijikdd1f71l5nbpw";
     };
 
diff --git a/pkgs/development/libraries/celt/0.7.nix b/pkgs/development/libraries/celt/0.7.nix
index 5b17c0b0618e..13a7393645f3 100644
--- a/pkgs/development/libraries/celt/0.7.nix
+++ b/pkgs/development/libraries/celt/0.7.nix
@@ -6,7 +6,7 @@ callPackage ./generic.nix (
     version = "0.7.1";
 
     src = fetchurl {
-      url = "http://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
+      url = "https://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
       sha256 = "0rihjgzrqcprsv8a1pmiglwik7xqbs2yw3fwd6gb28chnpgy5w4k";
     };
   }
diff --git a/pkgs/development/libraries/celt/default.nix b/pkgs/development/libraries/celt/default.nix
index 66bafff16584..06b720ef65c8 100644
--- a/pkgs/development/libraries/celt/default.nix
+++ b/pkgs/development/libraries/celt/default.nix
@@ -6,7 +6,7 @@ callPackage ./generic.nix (
     version = "0.11.3";
 
     src = fetchurl {
-      url = "http://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
+      url = "https://downloads.xiph.org/releases/celt/celt-${version}.tar.gz";
       sha256 = "0dh893wqbh0q4a0x1xyqryykmnhpv7mkblpch019s04a99fq2r3y";
     };
   }
