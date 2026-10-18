From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbsigntool: add loongarch64-linux support
Date: Sun, 18 Oct 2026 14:22:14 +0000
Message-ID: <575625.patch.7aded64c1a2e@nixpkgs.nixlore.dev>
In-Reply-To: <575625@nixpkgs.nixlore.dev>
References: <575625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575625/commits/7aded64c1a2eef784ad1e84971ddfdd7836168c2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbsigntool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sb/sbsigntool/package.nix b/pkgs/by-name/sb/sbsigntool/package.nix
index 8b546b35fd53..03107b8a27bd 100644
--- a/pkgs/by-name/sb/sbsigntool/package.nix
+++ b/pkgs/by-name/sb/sbsigntool/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "loongarch64-linux"
       "riscv64-linux"
     ]; # Broken on i686
     license = lib.licenses.gpl3;
