From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kexec-tools: add maintainer
Date: Sun, 27 Sep 2026 01:52:48 +0000
Message-ID: <567312.patch.da0c95f456bf@nixpkgs.nixlore.dev>
In-Reply-To: <567312@nixpkgs.nixlore.dev>
References: <567312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567312/commits/da0c95f456bf8c7f892cb4a59b1367f0c6d08fe6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kexec-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index fa65622e8444..bfcde6c16868 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -78,5 +78,6 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.gpl2Only;
     mainProgram = "kexec";
+    maintainers = [ lib.maintainers.zowoq ];
   };
 }
