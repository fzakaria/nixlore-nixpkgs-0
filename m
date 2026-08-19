From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goimapnotify: 2.5.7 -> 2.6.0
Date: Wed, 19 Aug 2026 00:52:33 +0000
Message-ID: <554135.patch.cebeaadc72ee@nixpkgs.nixlore.dev>
In-Reply-To: <554135@nixpkgs.nixlore.dev>
References: <554135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554135/commits/cebeaadc72ee31bbf7a20137b4795e2887de70dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goimapnotify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goimapnotify/package.nix b/pkgs/by-name/go/goimapnotify/package.nix
index fca8347707e5..9328cfaa9a64 100644
--- a/pkgs/by-name/go/goimapnotify/package.nix
+++ b/pkgs/by-name/go/goimapnotify/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goimapnotify";
-  version = "2.5.7";
+  version = "2.6.0";
 
   src = fetchFromGitLab {
     owner = "shackra";
     repo = "goimapnotify";
     tag = finalAttrs.version;
-    hash = "sha256-c84vjn9oYb6EdKG3gLrW6kF+IESgdVyEAKE4JulEQ8k=";
+    hash = "sha256-SpbIuH13PUuyWByrIaCqRWgCyszVJoJcwGYk5KL/v8M=";
   };
 
-  vendorHash = "sha256-3yavkH0b4ZLLt1a7MhdeHSNVAAOYKiKC+D9zfEv9bSA=";
+  vendorHash = null;
 
   postPatch = ''
     for f in internal/util/command.go internal/util/command_test.go; do
