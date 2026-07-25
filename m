From: =?utf-8?q?Alberto_Francisco_Solaz_Garc=C3=ADa?= <albfsg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] valgrind: add albfsg as maintainer
Date: Sat, 25 Jul 2026 06:02:54 +0000
Message-ID: <545510.patch.863a5fb60d17@nixpkgs.nixlore.dev>
In-Reply-To: <545510@nixpkgs.nixlore.dev>
References: <545510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545510/commits/863a5fb60d179a58a2f22109594f240ec8e6986f
X-GitHub-Login: albfsg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 25bc383f0ecb..e623d242bfb0 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -118,6 +118,8 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     mainProgram = "valgrind";
 
+    maintainers = with lib.maintainers; [ albfsg ];
+
     platforms =
       with lib.platforms;
       lib.intersectLists (x86 ++ power ++ s390x ++ armv7 ++ aarch64 ++ mips ++ riscv64) (
