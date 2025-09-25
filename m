From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mlocate: replace `sha256` with `hash`
Date: Thu, 25 Sep 2025 20:21:59 +0000
Message-ID: <446146.patch.c864826e523c@nixpkgs.nixlore.dev>
In-Reply-To: <446146@nixpkgs.nixlore.dev>
References: <446146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446146/commits/c864826e523ca468ba1a1f0eeab6922036133248
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlocate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ml/mlocate/package.nix b/pkgs/by-name/ml/mlocate/package.nix
index b095b45bb67e..12703d4600b0 100644
--- a/pkgs/by-name/ml/mlocate/package.nix
+++ b/pkgs/by-name/ml/mlocate/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://releases.pagure.org/mlocate/mlocate-${finalAttrs.version}.tar.xz";
-    sha256 = "0gi6y52gkakhhlnzy0p6izc36nqhyfx5830qirhvk3qrzrwxyqrh";
+    hash = "sha256-MGPfef4Zj7lhjhgMVLrzEFsz2I/mAv8thXCq+UTxJj4=";
   };
 
   makeFlags = [
