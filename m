From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] nixseparatedebuginfod2: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:52 +0000
Message-ID: <472429.patch.607bc9ad37e4@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/607bc9ad37e4bfbdbc444e8442a219b0ed5bc820
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixseparatedebuginfod2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix b/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
index 42f9613df285..d01deb4f7902 100644
--- a/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
+++ b/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage rec {
   passthru.tests = { inherit (nixosTests) nixseparatedebuginfod2; };
 
   # flaky tests
-  checkFlags = [ "--skip substituter::http" ];
+  checkFlags = [ "--skip=substituter::http" ];
 
   meta = {
     description = "Downloads and provides debug symbols and source code for nix derivations to gdb and other debuginfod-capable debuggers as needed";
