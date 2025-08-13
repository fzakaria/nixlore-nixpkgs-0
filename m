From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubstaff: 1.7.3-6c31e21a -> 1.7.4-d4458b13
Date: Wed, 13 Aug 2025 04:53:00 +0000
Message-ID: <433276.patch.9662fc850b23@nixpkgs.nixlore.dev>
In-Reply-To: <433276@nixpkgs.nixlore.dev>
References: <433276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433276/commits/9662fc850b23601ddd1e6970417524291cbf45b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubstaff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index faa2527c7e1c..6fa289874cbf 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -29,9 +29,9 @@
 }:
 
 let
-  url = "https://app.hubstaff.com/download/9979-standard-linux-1-7-3-release/sh";
-  version = "1.7.3-6c31e21a";
-  sha256 = "sha256:1gvdw4inz3vcbx5b0swi64b9i7sglvd6lx2jk40wf4r57rhsdkiw";
+  url = "https://app.hubstaff.com/download/10276-standard-linux-1-7-4-release/sh";
+  version = "1.7.4-d4458b13";
+  sha256 = "sha256:16ml8ykhrlis2fa3a01cqy5xs6l423ljfsal7gxdnqza7vphayhw";
 
   rpath = lib.makeLibraryPath [
     libX11
