From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpdump: 1.9 -> 1.10
Date: Thu, 19 Feb 2026 22:48:06 +0000
Message-ID: <492286.patch.aa9e372761c6@nixpkgs.nixlore.dev>
In-Reply-To: <492286@nixpkgs.nixlore.dev>
References: <492286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492286/commits/aa9e372761c6c168beb9e3253f334ed5e3fc104a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhcpdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dh/dhcpdump/package.nix b/pkgs/by-name/dh/dhcpdump/package.nix
index f3df31573529..c5fd112f906a 100644
--- a/pkgs/by-name/dh/dhcpdump/package.nix
+++ b/pkgs/by-name/dh/dhcpdump/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dhcpdump";
-  version = "1.9";
+  version = "1.10";
 
   src = fetchFromGitHub {
     owner = "bbonev";
     repo = "dhcpdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ck6DLsLQ00unNqPLBKkxaJLDCaPFjTFJcQjTbKSq0U8=";
+    hash = "sha256-EtCwtRvAvZdfW/6MjHEXJTHoD/OknJeZJ7q0qb+CzeE=";
   };
 
   strictDeps = true;
