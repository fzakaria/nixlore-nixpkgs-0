From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libuchardet: enable structuredAttrs
Date: Mon, 30 Nov 2026 15:10:27 +0000
Message-ID: <595610.patch.311282dbbd30@nixpkgs.nixlore.dev>
In-Reply-To: <595610@nixpkgs.nixlore.dev>
References: <595610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595610/commits/311282dbbd30d1194313a052a642d25a1532df0d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuchardet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libuchardet/package.nix b/pkgs/by-name/li/libuchardet/package.nix
index ab0062725809..3b80d76981c4 100644
--- a/pkgs/by-name/li/libuchardet/package.nix
+++ b/pkgs/by-name/li/libuchardet/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isi686; # tests fail on i686
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Mozilla's Universal Charset Detector C/C++ API";
     mainProgram = "uchardet";
