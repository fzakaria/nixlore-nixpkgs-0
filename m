From: "Max Karou" <maxkarou@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amber-lang: add comment for patch removal
Date: Fri, 02 Jan 2026 23:24:04 +0000
Message-ID: <476414.patch.c78b82c84c91@nixpkgs.nixlore.dev>
In-Reply-To: <476414@nixpkgs.nixlore.dev>
References: <476414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476414/commits/c78b82c84c9124f1fae142028ba3b15b0591488e
X-GitHub-Login: 52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lang/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
index 2767529a0064..a704fbd47fa1 100644
--- a/pkgs/by-name/am/amber-lang/package.nix
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage rec {
   };
 
   patches = [
+    # Upstreamed in #995, can be removed in >= 0.5.2
+    # github.com/amber-lang/amber/pull/995
     ./fix_word_boundaries.patch
   ];
 
