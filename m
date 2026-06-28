From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix download issue for new release
Date: Sun, 28 Jun 2026 08:03:02 +0000
Message-ID: <536226.patch.75c4f9446e9c@nixpkgs.nixlore.dev>
In-Reply-To: <536226@nixpkgs.nixlore.dev>
References: <536226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536226/commits/75c4f9446e9cdf5a96c8547c2eb6e986511917da
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 5d7ebc7cd87b..cf30c54fe8c3 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -54,6 +54,8 @@
 
   # GCC
   gcc = [
+    "https://gcc.gnu.org/pub/gcc/"
+    "https://sourceware.org/pub/gcc/"
     "https://mirror.koddos.net/gcc/"
     "https://bigsearcher.com/mirrors/gcc/"
     "ftp://ftp.nluug.nl/mirror/languages/gcc/"
