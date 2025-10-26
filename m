From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cotton: mark as vulnerable to CVE-2025-62518
Date: Sun, 26 Oct 2025 19:59:39 +0000
Message-ID: <455990.patch.e927cf718bb6@nixpkgs.nixlore.dev>
In-Reply-To: <455990@nixpkgs.nixlore.dev>
References: <455990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455990/commits/e927cf718bb659617dbeaed2edac0316fd73e591
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d58c255cb5b7392500108772c33f49aa26af2a4b)
---
 pkgs/by-name/co/cotton/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/cotton/package.nix b/pkgs/by-name/co/cotton/package.nix
index 316dd23f6215..0e85fb38c8f6 100644
--- a/pkgs/by-name/co/cotton/package.nix
+++ b/pkgs/by-name/co/cotton/package.nix
@@ -26,5 +26,9 @@ rustPlatform.buildRustPackage rec {
       dit7ya
       figsoda
     ];
+
+    knownVulnerabilities = [
+      "'cotton' is vulnerable to CVE-2025-62518"
+    ];
   };
 }
