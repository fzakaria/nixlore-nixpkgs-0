From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubstaff: 1.7.4-d4458b13 -> 1.7.5-a68a2738
Date: Mon, 01 Sep 2025 02:21:37 +0000
Message-ID: <439046.patch.4172902549b7@nixpkgs.nixlore.dev>
In-Reply-To: <439046@nixpkgs.nixlore.dev>
References: <439046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439046/commits/4172902549b717fb862618c8435aadf2687b1056
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubstaff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 6fa289874cbf..2c63eb7ceab4 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -29,9 +29,9 @@
 }:
 
 let
-  url = "https://app.hubstaff.com/download/10276-standard-linux-1-7-4-release/sh";
-  version = "1.7.4-d4458b13";
-  sha256 = "sha256:16ml8ykhrlis2fa3a01cqy5xs6l423ljfsal7gxdnqza7vphayhw";
+  url = "https://app.hubstaff.com/download/10606-standard-linux-1-7-5-release/sh";
+  version = "1.7.5-a68a2738";
+  sha256 = "sha256:19rp5xldhfx48v8hdbvxbvv1j2n3wn5rymm82gryz620kfiandfb";
 
   rpath = lib.makeLibraryPath [
     libX11
