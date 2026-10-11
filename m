From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbsigntool: add riscv64-linux support
Date: Sun, 11 Oct 2026 05:14:14 +0000
Message-ID: <572695.patch.60d8f25848b3@nixpkgs.nixlore.dev>
In-Reply-To: <572695@nixpkgs.nixlore.dev>
References: <572695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572695/commits/60d8f25848b3363f3c7a13ca301a13bf40fd4673
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbsigntool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sb/sbsigntool/package.nix b/pkgs/by-name/sb/sbsigntool/package.nix
index 1b9cad610339..8b546b35fd53 100644
--- a/pkgs/by-name/sb/sbsigntool/package.nix
+++ b/pkgs/by-name/sb/sbsigntool/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
     ]; # Broken on i686
     license = lib.licenses.gpl3;
   };
