From: =?utf-8?q?Nikodem_Rabuli=C5=84ski?= <nikodem@rabulinski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-runner: add nrabulinski as maintainer
Date: Tue, 09 Dec 2025 13:59:30 +0000
Message-ID: <469296.patch.52300c338773@nixpkgs.nixlore.dev>
In-Reply-To: <469296@nixpkgs.nixlore.dev>
References: <469296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469296/commits/52300c3387730306cc468a31a93f9bac06e14e8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 373c6b7009bcc8d3939def69e6d67bb0a1fe8df4)
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 8cb94479a2d7..5f3a114d3bc8 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -105,6 +105,7 @@ buildGoModule rec {
       emilylange
       christoph-heiss
       tebriel
+      nrabulinski
     ];
     mainProgram = "forgejo-runner";
   };
