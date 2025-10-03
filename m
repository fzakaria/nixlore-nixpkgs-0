From: "Dinesh Methre" <methre.d1n35h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] magic-vlsi: fix hash mismatch error
Date: Fri, 03 Oct 2025 23:33:25 +0000
Message-ID: <448377.patch.6f4d91bdc9d9@nixpkgs.nixlore.dev>
In-Reply-To: <448377@nixpkgs.nixlore.dev>
References: <448377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448377/commits/6f4d91bdc9d97fddf942791aac43cea9d6136168
X-GitHub-Login: segf4u1t-139
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-vlsi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 2eef742ff097..a10cc0a7c9f0 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = "${version}";
-    sha256 = "sha256-rCT/w2Y6eV0oc/dOoQitzOpy7xFcUC7tUpkzWRf/QAc=";
+    sha256 = "sha256-a3sSAvLarn33WqMovZu0rzvRqN4DfT+LZgUr3O5zdc8=";
     leaveDotGit = true;
   };
 
