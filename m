From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texlivePackages.texcount: set `meta.mainProgram`
Date: Wed, 13 May 2026 11:19:18 +0000
Message-ID: <519754.patch.e58fd1175712@nixpkgs.nixlore.dev>
In-Reply-To: <519754@nixpkgs.nixlore.dev>
References: <519754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519754/commits/e58fd1175712fc4ed72b47190bd45c2021d05d5b
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
index f2321c21cbc5..80b7128ca334 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
@@ -627,4 +627,6 @@ lib.recursiveUpdate orig rec {
       fi
     '';
   };
+
+  texcount.mainProgram = "texcount";
 }
