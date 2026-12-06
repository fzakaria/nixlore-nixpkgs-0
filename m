From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntbtls: add meta.problems.removal
Date: Sun, 06 Dec 2026 19:09:45 +0000
Message-ID: <598419.patch.249b895b0464@nixpkgs.nixlore.dev>
In-Reply-To: <598419@nixpkgs.nixlore.dev>
References: <598419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598419/commits/249b895b0464546506bb8a2ddeccbdc6f7ddf4c5
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntbtls/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nt/ntbtls/package.nix b/pkgs/by-name/nt/ntbtls/package.nix
index f9aee72fe168..fe5c31032d92 100644
--- a/pkgs/by-name/nt/ntbtls/package.nix
+++ b/pkgs/by-name/nt/ntbtls/package.nix
@@ -42,5 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
     maintainers = [ ];
+    problems.removal.message = "This package has been removed on unstable due to poor upstream maintenence, and only supporting TLS 1.2";
   };
 })
