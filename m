From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubstaff: 1.7.5-a68a2738 -> 1.7.8-c835b2c2
Date: Thu, 23 Oct 2025 17:41:59 +0000
Message-ID: <454980.patch.b1220143e9b1@nixpkgs.nixlore.dev>
In-Reply-To: <454980@nixpkgs.nixlore.dev>
References: <454980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454980/commits/b1220143e9b1d82e7bf242cd5031b90e899410b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubstaff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 26d8bfc32fd0..e9c0e0f22651 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -29,9 +29,9 @@
 }:
 
 let
-  url = "https://app.hubstaff.com/download/10606-standard-linux-1-7-5-release/sh";
-  version = "1.7.5-a68a2738";
-  sha256 = "sha256:19rp5xldhfx48v8hdbvxbvv1j2n3wn5rymm82gryz620kfiandfb";
+  url = "https://app.hubstaff.com/download/11100-standard-linux-1-7-8-release/sh";
+  version = "1.7.8-c835b2c2";
+  sha256 = "sha256:0cv6b5rx1bjizwa22xlzmljwgcvm1mqyng79qqrdzmd0xy7c02pi";
 
   rpath = lib.makeLibraryPath [
     libX11
